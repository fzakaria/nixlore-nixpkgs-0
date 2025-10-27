From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fritzing: move to by-name
Date: Mon, 27 Oct 2025 13:32:12 +0000
Message-ID: <456202.patch.30166dda2db6@nixpkgs.nixlore.dev>
In-Reply-To: <456202@nixpkgs.nixlore.dev>
References: <456202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456202/commits/30166dda2db6bf12258c4174d27ba61cd06a5ef8
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/electronics/fritzing/default.nix  | 147 ------------------
 .../fritzing/fix-stricter-types.patch         |  57 -------
 .../fr/fritzing/fix-stricter-types.patch      |  57 +++++++
 pkgs/by-name/fr/fritzing/package.nix          | 147 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   2 -
 5 files changed, 204 insertions(+), 206 deletions(-)
 delete mode 100644 pkgs/applications/science/electronics/fritzing/default.nix
 delete mode 100644 pkgs/applications/science/electronics/fritzing/fix-stricter-types.patch
 create mode 100644 pkgs/by-name/fr/fritzing/fix-stricter-types.patch
 create mode 100644 pkgs/by-name/fr/fritzing/package.nix

diff --git a/pkgs/applications/science/electronics/fritzing/default.nix b/pkgs/applications/science/electronics/fritzing/default.nix
deleted file mode 100644
index 3977ac1249f2..000000000000
--- a/pkgs/applications/science/electronics/fritzing/default.nix
+++ /dev/null
@@ -1,147 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  wrapQtAppsHook,
-  qmake,
-  pkg-config,
-  qtbase,
-  qtsvg,
-  qttools,
-  qtserialport,
-  qtwayland,
-  qt5compat,
-  boost,
-  libngspice,
-  libgit2,
-  quazip,
-  clipper,
-}:
-
-let
-  # SHA256 of the fritzing-parts HEAD on the master branch,
-  # which contains the latest stable parts definitions
-  partsSha = "4f7d39b22a6c307e6cca62c7f78eae96696e8b2c";
-
-  parts = fetchFromGitHub {
-    owner = "fritzing";
-    repo = "fritzing-parts";
-    rev = partsSha;
-    hash = "sha256-mAzY5CVZJF5hAvWVlDiYRxoB+9mGDG9OI/8n9aY5aFE=";
-  };
-
-  # Header-only library
-  svgpp = fetchFromGitHub {
-    owner = "svgpp";
-    repo = "svgpp";
-    tag = "v1.3.1";
-    hash = "sha256-nW0ns06XWfUi22nOKZzFKgAOHVIlQqChW8HxUDOFMh4=";
-  };
-in
-
-stdenv.mkDerivation {
-  pname = "fritzing";
-  version = "1.0.5";
-
-  src = fetchFromGitHub {
-    owner = "fritzing";
-    repo = "fritzing-app";
-    rev = "b9add9eaa7c426963de20c8514a69d3f15e83bdf";
-    hash = "sha256-OnIX+2eXT0JAs6VgSAIr1t+2DhpoUDgKVGPFjjZrKas=";
-  };
-
-  patches = [
-    # Fix build with Qt >= 6.9
-    ./fix-stricter-types.patch
-  ];
-
-  nativeBuildInputs = [
-    qmake
-    pkg-config
-    qttools
-    wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    qtbase
-    qtsvg
-    qtserialport
-    qt5compat
-    boost
-    libgit2
-    quazip
-    libngspice
-    clipper
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
-    qtwayland
-  ];
-
-  postPatch = ''
-    # Use packaged quazip, libgit and ngspice
-    sed -i "/pri\/quazipdetect.pri/d" phoenix.pro
-    sed -i "/pri\/spicedetect.pri/d" phoenix.pro
-    substituteInPlace pri/libgit2detect.pri \
-      --replace-fail 'LIBGIT_STATIC = true' 'LIBGIT_STATIC = false'
-
-    #TODO: Do not hardcode SHA.
-    substituteInPlace src/fapplication.cpp \
-      --replace-fail 'PartsChecker::getSha(dir.absolutePath());' '"${partsSha}";'
-
-    substituteInPlace phoenix.pro \
-      --replace-fail "6.5.10" "${qtbase.version}"
-
-    substituteInPlace src/simulation/ngspice_simulator.cpp \
-      --replace-fail 'path + "/" + libName' '"${libngspice}/lib/libngspice.so"'
-
-    mkdir parts
-    cp -a ${parts}/* parts/
-  '';
-
-  env = {
-    NIX_CFLAGS_COMPILE = lib.concatStringsSep " " (
-      [
-        "-I${lib.getDev quazip}/include/QuaZip-Qt${lib.versions.major qtbase.version}-${quazip.version}"
-        "-I${svgpp}/include"
-        "-I${clipper}/include/polyclipping"
-      ]
-      ++ lib.optionals stdenv.hostPlatform.isDarwin [ "-F${qt5compat}/lib" ]
-    );
-    NIX_LDFLAGS = "-lquazip1-qt${lib.versions.major qtbase.version}";
-  };
-
-  qmakeFlags = [
-    "phoenix.pro"
-  ];
-
-  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    mkdir $out/Applications
-    mv $out/bin/Fritzing.app $out/Applications/Fritzing.app
-    cp FritzingInfo.plist $out/Applications/Fritzing.app/Contents/Info.plist
-    makeWrapper $out/Applications/Fritzing.app/Contents/MacOS/Fritzing $out/bin/Fritzing
-  '';
-
-  postFixup = ''
-    # generate the parts.db file
-    QT_QPA_PLATFORM=offscreen "$out/bin/Fritzing" \
-      -db "$out/share/fritzing/parts/parts.db" \
-      -pp "$out/share/fritzing/parts" \
-      -folder "$out/share/fritzing"
-  '';
-
-  meta = {
-    description = "Open source prototyping tool for Arduino-based projects";
-    homepage = "https://fritzing.org";
-    license = with lib.licenses; [
-      gpl3
-      cc-by-sa-30
-    ];
-    maintainers = with lib.maintainers; [
-      robberer
-      muscaln
-      iedame
-    ];
-    platforms = lib.platforms.unix;
-    mainProgram = "Fritzing";
-  };
-}
diff --git a/pkgs/applications/science/electronics/fritzing/fix-stricter-types.patch b/pkgs/applications/science/electronics/fritzing/fix-stricter-types.patch
deleted file mode 100644
index 49843e220535..000000000000
--- a/pkgs/applications/science/electronics/fritzing/fix-stricter-types.patch
+++ /dev/null
@@ -1,57 +0,0 @@
-diff --git a/src/items/paletteitembase.cpp b/src/items/paletteitembase.cpp
-index 49db343e..8760ba55 100644
---- a/src/items/paletteitembase.cpp
-+++ b/src/items/paletteitembase.cpp
-@@ -626,7 +626,7 @@ QString PaletteItemBase::retrieveSvg(ViewLayer::ViewLayerID viewLayerID, QHash<Q
- 
- 	//DebugDialog::debug(QString("path: %1").arg(path));
- 
--	QString svg = svgHash.value(path + xmlName + QString(QChar(m_viewLayerPlacement)), "");
-+	QString svg = svgHash.value(path + xmlName + QString(QChar(static_cast<ushort>(m_viewLayerPlacement))), "");
- 	if (!svg.isEmpty()) return svg;
- 
- 	SvgFileSplitter splitter;
-@@ -657,7 +657,7 @@ QString PaletteItemBase::retrieveSvg(ViewLayer::ViewLayerID viewLayerID, QHash<Q
- 		return "";
- 	}
- 	svg = splitter.elementString(xmlName);
--	svgHash.insert(path + xmlName + QString(QChar(m_viewLayerPlacement)), svg);
-+	svgHash.insert(path + xmlName + QString(QChar(static_cast<ushort>(m_viewLayerPlacement))), svg);
- 	return svg;
- }
- 
-diff --git a/src/items/resistor.cpp b/src/items/resistor.cpp
-index e2a23fd8..3fb4c669 100644
---- a/src/items/resistor.cpp
-+++ b/src/items/resistor.cpp
-@@ -260,7 +260,7 @@ bool Resistor::collectExtraInfo(QWidget * parent, const QString & family, const
- 		validator->setSymbol(OhmSymbol);
- 		validator->setConverter(TextUtils::convertFromPowerPrefix);
- 		validator->setBounds(MIN_RESISTANCE, MAX_RESISTANCE);
--		validator->setRegularExpression(QRegularExpression(QString("((\\d{1,10})|(\\d{1,10}\\.)|(\\d{1,10}\\.\\d{1,5}))[\\x%1umkMG]{0,1}[\\x03A9]{0,1}").arg(TextUtils::MicroSymbolCode, 4, 16, QChar('0'))));
-+		validator->setRegularExpression(QRegularExpression(QString("((\\d{1,10})|(\\d{1,10}\\.)|(\\d{1,10}\\.\\d{1,5}))[\\x%1umkMG]{0,1}[\\x03A9]{0,1}").arg(static_cast<int>(TextUtils::MicroSymbolCode), 4, 16, QChar('0'))));
- 		focusOutComboBox->setValidator(validator);
- 		connect(focusOutComboBox->validator(), SIGNAL(sendState(QValidator::State)), this, SLOT(textModified(QValidator::State)));
- 		connect(focusOutComboBox, SIGNAL(currentIndexChanged(int)), this, SLOT(resistanceEntry(int)));
-diff --git a/src/utils/textutils.cpp b/src/utils/textutils.cpp
-index a1a28d51..3d3aa8e0 100644
---- a/src/utils/textutils.cpp
-+++ b/src/utils/textutils.cpp
-@@ -79,7 +79,7 @@ const QString TextUtils::AdobeIllustratorIdentifier = "Generator: Adobe Illustra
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
diff --git a/pkgs/by-name/fr/fritzing/fix-stricter-types.patch b/pkgs/by-name/fr/fritzing/fix-stricter-types.patch
new file mode 100644
index 000000000000..49843e220535
--- /dev/null
+++ b/pkgs/by-name/fr/fritzing/fix-stricter-types.patch
@@ -0,0 +1,57 @@
+diff --git a/src/items/paletteitembase.cpp b/src/items/paletteitembase.cpp
+index 49db343e..8760ba55 100644
+--- a/src/items/paletteitembase.cpp
++++ b/src/items/paletteitembase.cpp
+@@ -626,7 +626,7 @@ QString PaletteItemBase::retrieveSvg(ViewLayer::ViewLayerID viewLayerID, QHash<Q
+ 
+ 	//DebugDialog::debug(QString("path: %1").arg(path));
+ 
+-	QString svg = svgHash.value(path + xmlName + QString(QChar(m_viewLayerPlacement)), "");
++	QString svg = svgHash.value(path + xmlName + QString(QChar(static_cast<ushort>(m_viewLayerPlacement))), "");
+ 	if (!svg.isEmpty()) return svg;
+ 
+ 	SvgFileSplitter splitter;
+@@ -657,7 +657,7 @@ QString PaletteItemBase::retrieveSvg(ViewLayer::ViewLayerID viewLayerID, QHash<Q
+ 		return "";
+ 	}
+ 	svg = splitter.elementString(xmlName);
+-	svgHash.insert(path + xmlName + QString(QChar(m_viewLayerPlacement)), svg);
++	svgHash.insert(path + xmlName + QString(QChar(static_cast<ushort>(m_viewLayerPlacement))), svg);
+ 	return svg;
+ }
+ 
+diff --git a/src/items/resistor.cpp b/src/items/resistor.cpp
+index e2a23fd8..3fb4c669 100644
+--- a/src/items/resistor.cpp
++++ b/src/items/resistor.cpp
+@@ -260,7 +260,7 @@ bool Resistor::collectExtraInfo(QWidget * parent, const QString & family, const
+ 		validator->setSymbol(OhmSymbol);
+ 		validator->setConverter(TextUtils::convertFromPowerPrefix);
+ 		validator->setBounds(MIN_RESISTANCE, MAX_RESISTANCE);
+-		validator->setRegularExpression(QRegularExpression(QString("((\\d{1,10})|(\\d{1,10}\\.)|(\\d{1,10}\\.\\d{1,5}))[\\x%1umkMG]{0,1}[\\x03A9]{0,1}").arg(TextUtils::MicroSymbolCode, 4, 16, QChar('0'))));
++		validator->setRegularExpression(QRegularExpression(QString("((\\d{1,10})|(\\d{1,10}\\.)|(\\d{1,10}\\.\\d{1,5}))[\\x%1umkMG]{0,1}[\\x03A9]{0,1}").arg(static_cast<int>(TextUtils::MicroSymbolCode), 4, 16, QChar('0'))));
+ 		focusOutComboBox->setValidator(validator);
+ 		connect(focusOutComboBox->validator(), SIGNAL(sendState(QValidator::State)), this, SLOT(textModified(QValidator::State)));
+ 		connect(focusOutComboBox, SIGNAL(currentIndexChanged(int)), this, SLOT(resistanceEntry(int)));
+diff --git a/src/utils/textutils.cpp b/src/utils/textutils.cpp
+index a1a28d51..3d3aa8e0 100644
+--- a/src/utils/textutils.cpp
++++ b/src/utils/textutils.cpp
+@@ -79,7 +79,7 @@ const QString TextUtils::AdobeIllustratorIdentifier = "Generator: Adobe Illustra
+ 
+ QList<QString> PowerPrefixes;
+ QList<double> PowerPrefixValues;
+-const QString TextUtils::PowerPrefixesString = QString("pnmkMGTu\\x%1").arg(MicroSymbolCode, 4, 16, QChar('0'));
++const QString TextUtils::PowerPrefixesString = QString("pnmkMGTu\\x%1").arg(static_cast<int>(MicroSymbolCode), 4, 16, QChar('0'));
+ 
+ typedef QHash<QString /*brokenFont*/, QString /*replacementFont*/> FixedFontsHash;
+ 
+@@ -763,7 +763,7 @@ QString TextUtils::convertExtendedChars(const QString & str)
+ 			result.append(c);
+ 		}
+ 		else {
+-			result.append(QString("&#x%1;").arg(c.unicode(), 0, 16));
++			result.append("&#x" + QString::number(c.unicode(), 16) + ";");
+ 		}
+ 	}
+ 
diff --git a/pkgs/by-name/fr/fritzing/package.nix b/pkgs/by-name/fr/fritzing/package.nix
new file mode 100644
index 000000000000..3977ac1249f2
--- /dev/null
+++ b/pkgs/by-name/fr/fritzing/package.nix
@@ -0,0 +1,147 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  wrapQtAppsHook,
+  qmake,
+  pkg-config,
+  qtbase,
+  qtsvg,
+  qttools,
+  qtserialport,
+  qtwayland,
+  qt5compat,
+  boost,
+  libngspice,
+  libgit2,
+  quazip,
+  clipper,
+}:
+
+let
+  # SHA256 of the fritzing-parts HEAD on the master branch,
+  # which contains the latest stable parts definitions
+  partsSha = "4f7d39b22a6c307e6cca62c7f78eae96696e8b2c";
+
+  parts = fetchFromGitHub {
+    owner = "fritzing";
+    repo = "fritzing-parts";
+    rev = partsSha;
+    hash = "sha256-mAzY5CVZJF5hAvWVlDiYRxoB+9mGDG9OI/8n9aY5aFE=";
+  };
+
+  # Header-only library
+  svgpp = fetchFromGitHub {
+    owner = "svgpp";
+    repo = "svgpp";
+    tag = "v1.3.1";
+    hash = "sha256-nW0ns06XWfUi22nOKZzFKgAOHVIlQqChW8HxUDOFMh4=";
+  };
+in
+
+stdenv.mkDerivation {
+  pname = "fritzing";
+  version = "1.0.5";
+
+  src = fetchFromGitHub {
+    owner = "fritzing";
+    repo = "fritzing-app";
+    rev = "b9add9eaa7c426963de20c8514a69d3f15e83bdf";
+    hash = "sha256-OnIX+2eXT0JAs6VgSAIr1t+2DhpoUDgKVGPFjjZrKas=";
+  };
+
+  patches = [
+    # Fix build with Qt >= 6.9
+    ./fix-stricter-types.patch
+  ];
+
+  nativeBuildInputs = [
+    qmake
+    pkg-config
+    qttools
+    wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    qtbase
+    qtsvg
+    qtserialport
+    qt5compat
+    boost
+    libgit2
+    quazip
+    libngspice
+    clipper
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    qtwayland
+  ];
+
+  postPatch = ''
+    # Use packaged quazip, libgit and ngspice
+    sed -i "/pri\/quazipdetect.pri/d" phoenix.pro
+    sed -i "/pri\/spicedetect.pri/d" phoenix.pro
+    substituteInPlace pri/libgit2detect.pri \
+      --replace-fail 'LIBGIT_STATIC = true' 'LIBGIT_STATIC = false'
+
+    #TODO: Do not hardcode SHA.
+    substituteInPlace src/fapplication.cpp \
+      --replace-fail 'PartsChecker::getSha(dir.absolutePath());' '"${partsSha}";'
+
+    substituteInPlace phoenix.pro \
+      --replace-fail "6.5.10" "${qtbase.version}"
+
+    substituteInPlace src/simulation/ngspice_simulator.cpp \
+      --replace-fail 'path + "/" + libName' '"${libngspice}/lib/libngspice.so"'
+
+    mkdir parts
+    cp -a ${parts}/* parts/
+  '';
+
+  env = {
+    NIX_CFLAGS_COMPILE = lib.concatStringsSep " " (
+      [
+        "-I${lib.getDev quazip}/include/QuaZip-Qt${lib.versions.major qtbase.version}-${quazip.version}"
+        "-I${svgpp}/include"
+        "-I${clipper}/include/polyclipping"
+      ]
+      ++ lib.optionals stdenv.hostPlatform.isDarwin [ "-F${qt5compat}/lib" ]
+    );
+    NIX_LDFLAGS = "-lquazip1-qt${lib.versions.major qtbase.version}";
+  };
+
+  qmakeFlags = [
+    "phoenix.pro"
+  ];
+
+  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    mkdir $out/Applications
+    mv $out/bin/Fritzing.app $out/Applications/Fritzing.app
+    cp FritzingInfo.plist $out/Applications/Fritzing.app/Contents/Info.plist
+    makeWrapper $out/Applications/Fritzing.app/Contents/MacOS/Fritzing $out/bin/Fritzing
+  '';
+
+  postFixup = ''
+    # generate the parts.db file
+    QT_QPA_PLATFORM=offscreen "$out/bin/Fritzing" \
+      -db "$out/share/fritzing/parts/parts.db" \
+      -pp "$out/share/fritzing/parts" \
+      -folder "$out/share/fritzing"
+  '';
+
+  meta = {
+    description = "Open source prototyping tool for Arduino-based projects";
+    homepage = "https://fritzing.org";
+    license = with lib.licenses; [
+      gpl3
+      cc-by-sa-30
+    ];
+    maintainers = with lib.maintainers; [
+      robberer
+      muscaln
+      iedame
+    ];
+    platforms = lib.platforms.unix;
+    mainProgram = "Fritzing";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9e61510636ce..9cfd1c24c1b7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10997,8 +10997,6 @@ with pkgs;
     sqlite = sqlite.override { enableDeserialize = true; };
   };
 
-  fritzing = qt6Packages.callPackage ../applications/science/electronics/fritzing { };
-
   fvwm = fvwm2;
 
   gaucheBootstrap = callPackage ../development/interpreters/gauche/boot.nix { };
