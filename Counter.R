library(shiny)

ui <- fluidPage(
  titlePanel("Simple counter application"),
  
  sidebarLayout(
    sidebarPanel(
      actionButton("inc", "Increment"),
    ),
    
    mainPanel(
      h3("Current count:"),
      textOutput("count")
    )
  )
)

server <- function(input, output, session) {
  # TODO: Create reactiveVal to store the count
  count <- reactiveVal(0)
  
  # TODO: Define an observer to update count based on button clicks
  observeEvent(input$inc, {
    count(count() + 1)
  })
  # TODO: Render the current count
  output$count <- renderText({
    count()
  })
}


shinyApp(ui, server)

