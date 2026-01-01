From: "Joost Nieuwenhuijse" <joost@newhouse.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sonic-visualiser: 4.5.1 -> 5.2.1
Date: Thu, 01 Jan 2026 17:52:52 +0000
Message-ID: <475971.patch.3182f86482d7@nixpkgs.nixlore.dev>
In-Reply-To: <475971@nixpkgs.nixlore.dev>
References: <475971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475971/commits/3182f86482d76cea4b86d9641cba6b8438eec0a7
X-GitHub-Login: joostn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../so/sonic-visualiser/fix-atomic-qt.patch   | 63 +++++++++++++++++++
 .../sonic-visualiser/fix-modifier-names.patch | 14 +++++
 pkgs/by-name/so/sonic-visualiser/package.nix  | 59 ++++++++---------
 3 files changed, 107 insertions(+), 29 deletions(-)
 create mode 100644 pkgs/by-name/so/sonic-visualiser/fix-atomic-qt.patch
 create mode 100644 pkgs/by-name/so/sonic-visualiser/fix-modifier-names.patch

diff --git a/pkgs/by-name/so/sonic-visualiser/fix-atomic-qt.patch b/pkgs/by-name/so/sonic-visualiser/fix-atomic-qt.patch
new file mode 100644
index 000000000000..c0bb05bfc2f6
--- /dev/null
+++ b/pkgs/by-name/so/sonic-visualiser/fix-atomic-qt.patch
@@ -0,0 +1,63 @@
+diff --git a/svcore/data/model/EditableDenseThreeDimensionalModel.cpp b/svcore/data/model/EditableDenseThreeDimensionalModel.cpp
+index da5ff90..7a62163 100644
+--- a/svcore/data/model/EditableDenseThreeDimensionalModel.cpp
++++ b/svcore/data/model/EditableDenseThreeDimensionalModel.cpp
+@@ -458,10 +458,10 @@ EditableDenseThreeDimensionalModel::toXml(QTextStream &out,
+     Model::toXml
+         (out, indent,
+          QString("type=\"dense\" dimensions=\"3\" windowSize=\"%1\" yBinCount=\"%2\" minimum=\"%3\" maximum=\"%4\" dataset=\"%5\" startFrame=\"%6\" %7")
+-         .arg(m_resolution)
+-         .arg(m_yBinCount)
+-         .arg(m_minimum)
+-         .arg(m_maximum)
++         .arg(m_resolution.load())
++         .arg(m_yBinCount.load())
++         .arg(m_minimum.load())
++         .arg(m_maximum.load())
+          .arg(getExportId())
+          .arg(m_startFrame)
+          .arg(extraAttributes));
+diff --git a/svcore/data/model/NoteModel.h b/svcore/data/model/NoteModel.h
+index 8c3a421..28e145c 100644
+--- a/svcore/data/model/NoteModel.h
++++ b/svcore/data/model/NoteModel.h
+@@ -403,8 +403,8 @@ public:
+              .arg(m_events.getExportId())
+              .arg(m_subtype == FLEXI_NOTE ? "flexinote" : "note")
+              .arg(m_valueQuantization)
+-             .arg(m_valueMinimum)
+-             .arg(m_valueMaximum)
++             .arg(m_valueMinimum.load())
++             .arg(m_valueMaximum.load())
+              .arg(encodeEntities(m_units))
+              .arg(extraAttributes));
+         
+diff --git a/svcore/data/model/RegionModel.h b/svcore/data/model/RegionModel.h
+index 916a047..db021ae 100644
+--- a/svcore/data/model/RegionModel.h
++++ b/svcore/data/model/RegionModel.h
+@@ -335,8 +335,8 @@ public:
+              .arg(m_events.getExportId())
+              .arg("region")
+              .arg(m_valueQuantization)
+-             .arg(m_valueMinimum)
+-             .arg(m_valueMaximum)
++             .arg(m_valueMinimum.load())
++             .arg(m_valueMaximum.load())
+              .arg(encodeEntities(m_units))
+              .arg(extraAttributes));
+         
+diff --git a/svcore/data/model/SparseTimeValueModel.h b/svcore/data/model/SparseTimeValueModel.h
+index fe6e70c..7033503 100644
+--- a/svcore/data/model/SparseTimeValueModel.h
++++ b/svcore/data/model/SparseTimeValueModel.h
+@@ -342,8 +342,8 @@ public:
+              .arg("true") // always true after model reaches 100% -
+                           // subsequent events are always notified
+              .arg(m_events.getExportId())
+-             .arg(m_valueMinimum)
+-             .arg(m_valueMaximum)
++             .arg(m_valueMinimum.load())
++             .arg(m_valueMaximum.load())
+              .arg(encodeEntities(m_units))
+              .arg(extraAttributes));
diff --git a/pkgs/by-name/so/sonic-visualiser/fix-modifier-names.patch b/pkgs/by-name/so/sonic-visualiser/fix-modifier-names.patch
new file mode 100644
index 000000000000..ff8182d11ffb
--- /dev/null
+++ b/pkgs/by-name/so/sonic-visualiser/fix-modifier-names.patch
@@ -0,0 +1,14 @@
+diff --git a/svgui/view/Pane.cpp b/svgui/view/Pane.cpp
+index fb802c4..9a8124c 100644
+--- a/svgui/view/Pane.cpp
++++ b/svgui/view/Pane.cpp
+@@ -1423,7 +1423,7 @@ modifierNames(Qt::KeyboardModifiers m)
+     if (m & Qt::GroupSwitchModifier) s << "GroupSwitch";
+     m &= (~ (Qt::ShiftModifier | Qt::ControlModifier | Qt::AltModifier |
+              Qt::MetaModifier | Qt::KeypadModifier | Qt::GroupSwitchModifier));
+-    if (m) s << QString(" (residue %1)").arg(m);
++    if (m) s << QString(" (residue %1)").arg(static_cast<int>(m));
+     if (s.empty()) return "(none)";
+     else return s.join(" | ");
+ }
+
diff --git a/pkgs/by-name/so/sonic-visualiser/package.nix b/pkgs/by-name/so/sonic-visualiser/package.nix
index 871f2893ca1f..1aef05fd357f 100644
--- a/pkgs/by-name/so/sonic-visualiser/package.nix
+++ b/pkgs/by-name/so/sonic-visualiser/package.nix
@@ -1,5 +1,3 @@
-# TODO add plugins having various licenses, see http://www.vamp-plugins.org/download.html
-
 {
   lib,
   stdenv,
@@ -29,53 +27,55 @@
   opusfile,
   meson,
   ninja,
-  cmake,
-  libsForQt5,
+  qt6,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "sonic-visualiser";
-  version = "4.5.1";
+  version = "5.2.1";
 
   src = fetchurl {
-    url = "https://code.soundsoftware.ac.uk/attachments/download/2841/sonic-visualiser-${finalAttrs.version}.tar.gz";
-    hash = "sha256-WauIaCWQs739IwJIorDCNymH//navxsbHUCVAUYl7+k=";
+    url = "https://github.com/sonic-visualiser/sonic-visualiser/releases/download/sv_v${finalAttrs.version}/sonic-visualiser-${finalAttrs.version}.tar.gz";
+    hash = "sha256-LzOK8CMekwU5xeXgTax8M4QleGbMKf2hEiFfjEEImMk=";
   };
 
   nativeBuildInputs = [
     meson
     ninja
-    cmake
     pkg-config
-    libsForQt5.wrapQtAppsHook
+    qt6.wrapQtAppsHook
   ];
+
   buildInputs = [
-    libsndfile
-    libsForQt5.qtbase
-    libsForQt5.qtsvg
+    alsa-lib
+    bzip2
+    capnproto
     fftw
     fftwFloat
-    bzip2
-    lrdf
-    rubberband
-    libsamplerate
-    vamp-plugin-sdk
-    alsa-lib
-    redland
-    serd
-    sord
-    # optional
-    libjack2
-    # portaudio
-    libpulseaudio
-    libmad
     libfishsound
+    libid3tag
+    libjack2
     liblo
-    libx11
-    capnproto
+    libmad
     liboggz
-    libid3tag
+    libpulseaudio
+    libsamplerate
+    libsndfile
+    libx11
+    lrdf
     opusfile
+    qt6.qtbase
+    qt6.qtsvg
+    redland
+    rubberband
+    serd
+    sord
+    vamp-plugin-sdk
+  ];
+
+  patches = [
+    ./fix-atomic-qt.patch
+    ./fix-modifier-names.patch
   ];
 
   enableParallelBuilding = true;
@@ -86,5 +86,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl2Plus;
     maintainers = with lib.maintainers; [ marcweber ];
     platforms = lib.platforms.linux;
+    mainProgram = "sonic-visualiser";
   };
 })
