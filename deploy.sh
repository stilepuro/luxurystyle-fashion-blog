#!/bin/bash

# 🚀 Deployment Script per LuxuryStyle Fashion Blog
# Questo script prepara il sito per il deployment su varie piattaforme

echo "🌟 LuxuryStyle - Fashion Blog Deployment Script"
echo "=================================================="

# Crea directory di deploy
mkdir -p deploy_package
echo "📁 Creazione pacchetto di deployment..."

# Copia file principali
cp index.html deploy_package/
cp styles.css deploy_package/
cp script.js deploy_package/

# Crea directory immagini
mkdir -p deploy_package/images
cp -r images/* deploy_package/images/

# Crea .gitignore per GitHub Pages
cat > deploy_package/.gitignore << EOF
# Dependencies
node_modules/
npm-debug.log*
yarn-debug.log*
yarn-error.log*

# Runtime data
pids
*.pid
*.seed
*.pid.lock

# Coverage directory used by tools like istanbul
coverage/

# nyc test coverage
.nyc_output

# Environment variables
.env
.env.local
.env.development.local
.env.test.local
.env.production.local

# Logs
logs
*.log

# OS generated files
.DS_Store
.DS_Store?
._*
.Spotlight-V100
.Trashes
ehthumbs.db
Thumbs.db

# IDE files
.vscode/
.idea/
*.swp
*.swo
*~

# Temporary files
*.tmp
*.temp
EOF

# Crea README per deploy
cat > deploy_package/DEPLOY.md << EOF
# 🚀 Deploy Instructions

## Netlify (Raccomandato)
1. Vai su https://netlify.com
2. Drag & drop questa cartella su "Deploy manually"
3. Il tuo sito sarà online immediatamente!
4. Per dominio personalizzato: Settings → Domain management

## Vercel
1. Vai su https://vercel.com
2. "New Project" → "Import Third-Party Git Repository"
3. Upload questa cartella
4. Deploy automatico

## GitHub Pages
1. Crea repository su GitHub
2. Upload tutti i file
3. Settings → Pages → Source: Deploy from a branch
4. Sito disponibile su username.github.io/repository-name

## Surge.sh
1. npm install -g surge
2. cd deploy_package
3. surge
4. Segui le istruzioni

Buona fortuna! 🎉
EOF

# Crea index di deploy info
cat > deploy_package/index_info.html << EOF
<!DOCTYPE html>
<html>
<head>
    <title>Deployment Package - LuxuryStyle</title>
    <style>
        body { font-family: Arial, sans-serif; padding: 40px; background: #f5f1ed; }
        .container { max-width: 800px; margin: 0 auto; background: white; padding: 40px; border-radius: 8px; }
        .highlight { color: #AE956B; font-weight: bold; }
        .step { margin: 20px 0; padding: 15px; background: #f9f9f9; border-left: 4px solid #AE956B; }
    </style>
</head>
<body>
    <div class="container">
        <h1>🌟 LuxuryStyle Fashion Blog</h1>
        <h2>Package di Deployment Pronto!</h2>
        
        <p>Il tuo sito web di moda di lusso è pronto per essere pubblicato online.</p>
        
        <div class="step">
            <h3>1. Netlify (Più Facile)</h3>
            <p>Vai su <strong>netlify.com</strong> → Trascina questa cartella → <span class="highlight">Deploy automatico!</span></p>
        </div>
        
        <div class="step">
            <h3>2. Vercel</h3>
            <p>Vai su <strong>vercel.com</strong> → New Project → Upload cartella</p>
        </div>
        
        <div class="step">
            <h3>3. GitHub Pages</h3>
            <p>Crea repository → Upload files → Settings → Pages</p>
        </div>
        
        <div class="step">
            <h3>4. Surge.sh</h3>
            <p>Terminal: <code>npm install -g surge && cd deploy_package && surge</code></p>
        </div>
        
        <h2>Caratteristiche del Sito</h2>
        <ul>
            <li>✅ Design elegante ispirato a The Blonde Salad</li>
            <li>✅ Completamente responsive</li>
            <li>✅ 20+ immagini di alta qualità</li>
            <li>✅ Galleria shopping interattiva</li>
            <li>✅ Sezioni blog complete</li>
            <li>✅ SEO ottimizzato</li>
            <li>✅ Performance elevate</li>
        </ul>
        
        <p><strong>Il tuo sito sarà online in meno di 5 minuti! 🚀</strong></p>
    </div>
</body>
</html>
EOF

# Comprimi il package
echo "📦 Creazione file ZIP..."
zip -r LuxuryStyle_FashionBlog.zip deploy_package/ > /dev/null 2>&1

# Statistiche
echo ""
echo "📊 Statistiche del Progetto:"
echo "   • HTML: $(wc -l < index.html) righe"
echo "   • CSS: $(wc -l < styles.css) righe"  
echo "   • JavaScript: $(wc -l < script.js) righe"
echo "   • Immagini: $(ls images/ | wc -l) file"
echo "   • Dimensione totale: $(du -sh . | cut -f1)"
echo ""
echo "✅ Pacchetto di deployment creato: LuxuryStyle_FashionBlog.zip"
echo ""
echo "🌐 PROSSIMI PASSI:"
echo "1. Scarica il file ZIP"
echo "2. Vai su netlify.com"
echo "3. Trascina la cartella deploy_package/"
echo "4. IL TUO SITO SARA ONLINE! 🎉"
echo ""
echo "📋 File inclusi nel deployment:"
echo "   • index.html (pagina principale)"
echo "   • styles.css (stili completi)"
echo "   • script.js (interattività)"
echo "   • images/ (tutte le immagini)"
echo "   • README completo"
echo ""
echo "🚀 Il tuo fashion blog di lusso ti aspetta online!"