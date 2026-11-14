From: =?utf-8?q?Mustafa_=C3=87al=C4=B1=C5=9Fkan?= <muscaln@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fritzing: 1.0.6 -> 1.0.8
Date: Sat, 14 Nov 2026 20:45:44 +0000
Message-ID: <588342.patch.237e27680f0d@nixpkgs.nixlore.dev>
In-Reply-To: <588342@nixpkgs.nixlore.dev>
References: <588342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588342/commits/237e27680f0d2dd93066aeda77525e7a93219c5c
X-GitHub-Login: muscaln
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../fr/fritzing/fix-stricter-types.patch      | 105 ------------------
 pkgs/by-name/fr/fritzing/package.nix          |  17 +--
 2 files changed, 6 insertions(+), 116 deletions(-)
 delete mode 100644 pkgs/by-name/fr/fritzing/fix-stricter-types.patch

diff --git a/pkgs/by-name/fr/fritzing/fix-stricter-types.patch b/pkgs/by-name/fr/fritzing/fix-stricter-types.patch
deleted file mode 100644
index ee8dc5fe1fef..000000000000
--- a/pkgs/by-name/fr/fritzing/fix-stricter-types.patch
+++ /dev/null
@@ -1,105 +0,0 @@
-diff --git i/src/commands.cpp w/src/commands.cpp
-index fb808bff..5ffd6265 100644
---- i/src/commands.cpp
-+++ w/src/commands.cpp
-@@ -509,7 +509,7 @@ QString FlipItemCommand::getParamString() const {
- 	       + BaseCommand::getParamString() +
- 	       QString(" id:%1 by:%2")
- 	       .arg(m_itemID)
--	       .arg(m_orientation);
-+	       .arg(static_cast<int>(m_orientation));
- }
- 
- /////////////////////////////////////////////////////////////////////////////////////////////////////////////////
-@@ -1830,7 +1830,7 @@ QString RotateFlipLabelCommand::getParamString() const {
- 	}
- 	
- 	result += QString(" id:%1 degrees:%2 orientation:%3")
--	          .arg(m_itemID).arg(m_degrees).arg(m_orientation);
-+	          .arg(static_cast<int>(m_itemID)).arg(m_degrees).arg(static_cast<int>(m_orientation));
- 	
- 	return result;
- }
-diff --git i/src/items/itembase.cpp w/src/items/itembase.cpp
-index 431bab55..80b37cb1 100644
---- i/src/items/itembase.cpp
-+++ w/src/items/itembase.cpp
-@@ -2006,7 +2006,7 @@ void ItemBase::debugInfo2(const QString & msg) const
- 	                   .arg(this->instanceTitle())
- 	                   .arg(this->viewLayerID())
- 	                   .arg(this->viewLayerPlacement())
--	                   .arg(this->wireFlags())
-+	                   .arg(static_cast<int>(this->wireFlags()))
- 			   .arg((long) dynamic_cast<const QGraphicsItem *>(this), 0, 16)
- 	                   .arg(m_viewID)
- 	                   .arg(this->zValue())
-diff --git i/src/items/paletteitembase.cpp w/src/items/paletteitembase.cpp
-index 98676ccd..95e4bb2d 100644
---- i/src/items/paletteitembase.cpp
-+++ w/src/items/paletteitembase.cpp
-@@ -653,7 +653,7 @@ QString PaletteItemBase::retrieveSvg(ViewLayer::ViewLayerID viewLayerID, QHash<Q
- 
- 	//DebugDialog::debug(QString("path: %1").arg(path));
- 
--	QString svg = svgHash.value(path + xmlName + QString(QChar(m_viewLayerPlacement)), "");
-+	QString svg = svgHash.value(path + xmlName + QString(QChar(static_cast<ushort>(m_viewLayerPlacement))), "");
- 	if (!svg.isEmpty()) return svg;
- 
- 	SvgFileSplitter splitter;
-@@ -684,7 +684,7 @@ QString PaletteItemBase::retrieveSvg(ViewLayer::ViewLayerID viewLayerID, QHash<Q
- 		return "";
- 	}
- 	svg = splitter.elementString(xmlName);
--	svgHash.insert(path + xmlName + QString(QChar(m_viewLayerPlacement)), svg);
-+	svgHash.insert(path + xmlName + QString(QChar(static_cast<ushort>(m_viewLayerPlacement))), svg);
- 	return svg;
- }
- 
-diff --git i/src/items/resistor.cpp w/src/items/resistor.cpp
-index e2a23fd8..3fb4c669 100644
---- i/src/items/resistor.cpp
-+++ w/src/items/resistor.cpp
-@@ -260,7 +260,7 @@ bool Resistor::collectExtraInfo(QWidget * parent, const QString & family, const
- 		validator->setSymbol(OhmSymbol);
- 		validator->setConverter(TextUtils::convertFromPowerPrefix);
- 		validator->setBounds(MIN_RESISTANCE, MAX_RESISTANCE);
--		validator->setRegularExpression(QRegularExpression(QString("((\\d{1,10})|(\\d{1,10}\\.)|(\\d{1,10}\\.\\d{1,5}))[\\x%1umkMG]{0,1}[\\x03A9]{0,1}").arg(TextUtils::MicroSymbolCode, 4, 16, QChar('0'))));
-+		validator->setRegularExpression(QRegularExpression(QString("((\\d{1,10})|(\\d{1,10}\\.)|(\\d{1,10}\\.\\d{1,5}))[\\x%1umkMG]{0,1}[\\x03A9]{0,1}").arg(static_cast<int>(TextUtils::MicroSymbolCode), 4, 16, QChar('0'))));
- 		focusOutComboBox->setValidator(validator);
- 		connect(focusOutComboBox->validator(), SIGNAL(sendState(QValidator::State)), this, SLOT(textModified(QValidator::State)));
- 		connect(focusOutComboBox, SIGNAL(currentIndexChanged(int)), this, SLOT(resistanceEntry(int)));
-diff --git i/src/sketch/sketchwidget.cpp w/src/sketch/sketchwidget.cpp
-index f10e56b6..e2c0bd10 100644
---- i/src/sketch/sketchwidget.cpp
-+++ w/src/sketch/sketchwidget.cpp
-@@ -1384,7 +1384,7 @@ long SketchWidget::createWire(ConnectorItem * from, ConnectorItem * to,
- 	                   .arg(newID)
- 	                   .arg(fromPos.x()).arg(fromPos.y())
- 	                   .arg(toPos.x()).arg(toPos.y())
--	                   .arg(wireFlags)
-+	                   .arg(static_cast<int>(wireFlags))
- 	                   .arg(from->attachedToTitle()).arg(from->connectorSharedID())
- 	                   .arg(to->attachedToTitle()).arg(to->connectorSharedID())
- 	                   .arg(m_viewID)
-diff --git i/src/utils/textutils.cpp w/src/utils/textutils.cpp
-index 9c6b3dee..5e89eb5b 100644
---- i/src/utils/textutils.cpp
-+++ w/src/utils/textutils.cpp
-@@ -80,7 +80,7 @@ const QString TextUtils::AdobeIllustratorIdentifier = "Generator: Adobe Illustra
- 
- QList<QString> PowerPrefixes;
- QList<double> PowerPrefixValues;
--const QString TextUtils::PowerPrefixesString = QString("pnmkMGTu\\x%1").arg(MicroSymbolCode, 4, 16, QChar('0'));
-+const QString TextUtils::PowerPrefixesString = QString("pnmkMGTu\\x%1").arg(static_cast<int>(MicroSymbolCode), 4, 16, QChar('0'));
- 
- typedef QHash<QString /*brokenFont*/, QString /*replacementFont*/> FixedFontsHash;
- 
-@@ -763,7 +763,7 @@ QString TextUtils::convertExtendedChars(const QString & str)
- 			result.append(c);
- 		}
- 		else {
--			result.append(QString("&#x%1;").arg(c.unicode(), 0, 16));
-+			result.append("&#x" + QString::number(c.unicode(), 16) + ";");
- 		}
- 	}
- 
diff --git a/pkgs/by-name/fr/fritzing/package.nix b/pkgs/by-name/fr/fritzing/package.nix
index 8ed20d76f33a..c1b8d9b4cda8 100644
--- a/pkgs/by-name/fr/fritzing/package.nix
+++ b/pkgs/by-name/fr/fritzing/package.nix
@@ -15,13 +15,13 @@
 let
   # SHA256 of the fritzing-parts HEAD on the develop branch,
   # which contains the latest stable parts definitions
-  partsSha = "73bc0559bb8399b2f895d68f032e41d7efc720c0";
+  partsSha = "27535f2fd02097be9bed229b75aa8e9be282a4a0";
 
   parts = fetchFromGitHub {
     owner = "fritzing";
     repo = "fritzing-parts";
     rev = partsSha;
-    hash = "sha256-2aXvSXWjQliEChQGhcCicOVoAqeNdeq69wQVYQsd2ew=";
+    hash = "sha256-+FiJFipMAV1KrAkyifYccmTzPCZkslJYjiYKehR7wdw=";
   };
 
   # Header-only library
@@ -35,20 +35,15 @@ in
 
 stdenv.mkDerivation {
   pname = "fritzing";
-  version = "1.0.6";
+  version = "1.0.8";
 
   src = fetchFromGitHub {
     owner = "fritzing";
     repo = "fritzing-app";
-    rev = "04e5bb0241e8f1de24d0fce9be070041c6d5b68e";
-    hash = "sha256-JlqBdzWscJoD859KMYgT/af41WNWThP65K3zh2PC2jM=";
+    rev = "5aa56a510183c23084990a6b4481708cad24c15b";
+    hash = "sha256-GWHWzQHRprlZzAlPYYaHuvMFg6fdmK7MLuE8FjQeACI=";
   };
 
-  patches = [
-    # Fix build with Qt >= 6.9
-    ./fix-stricter-types.patch
-  ];
-
   nativeBuildInputs = [
     kdePackages.qmake
     pkg-config
@@ -84,7 +79,7 @@ stdenv.mkDerivation {
       --replace-fail 'PartsChecker::getSha(dir.absolutePath());' '"${partsSha}";'
 
     substituteInPlace phoenix.pro \
-      --replace-fail "6.5.10" "${qt6.qtbase.version}"
+      --replace-fail "QT_MOST=6.10.10" "QT_MOST=${qt6.qtbase.version}"
 
     substituteInPlace src/simulation/ngspice_simulator.cpp \
       --replace-fail 'path + "/" + libName' '"${
