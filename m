From: "Atemu" <git@atemu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] qt6Packages: extend qt6 scope properly
Date: Thu, 18 Jun 2026 18:54:32 +0000
Message-ID: <533069.patch.466b148eecd0@nixpkgs.nixlore.dev>
In-Reply-To: <533069@nixpkgs.nixlore.dev>
References: <533069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533069/commits/466b148eecd0a6162c1eb1c033ca53a3bec0d80d
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/qt6-packages.nix | 200 +++++++++++++++-----------------
 1 file changed, 93 insertions(+), 107 deletions(-)

diff --git a/pkgs/top-level/qt6-packages.nix b/pkgs/top-level/qt6-packages.nix
index d17adae73183..7dc5320476b1 100644
--- a/pkgs/top-level/qt6-packages.nix
+++ b/pkgs/top-level/qt6-packages.nix
@@ -8,11 +8,9 @@
   lib,
   config,
   __splicedPackages,
-  makeScopeWithSplicing',
-  generateSplicesForMkScope,
-  stdenv,
   pkgsHostTarget,
-  kdePackages,
+  kdePackages, # TODO why tf. are we using its callPackage here??
+  ... # FIXME
 }:
 
 let
@@ -23,151 +21,139 @@ let
   qt6 = pkgsHostTarget.qt6;
 in
 
-makeScopeWithSplicing' {
-  otherSplices = generateSplicesForMkScope "qt6Packages";
-  f = (
-    self:
-    let
-      inherit (self) callPackage;
-      noExtraAttrs =
-        set:
-        lib.attrsets.removeAttrs set [
-          "extend"
-          "override"
-          "overrideScope"
-          "overrideDerivation"
-        ];
-    in
-    (noExtraAttrs qt6)
-    // {
+qt6.overrideScope (
+  final: prev:
+  let
+    inherit (final) callPackage;
+  in
+  {
 
-      # LIBRARIES
-      accounts-qt = callPackage ../development/libraries/accounts-qt { };
-      appstream-qt = callPackage ../development/libraries/appstream/qt.nix { };
+    # LIBRARIES
+    accounts-qt = callPackage ../development/libraries/accounts-qt { };
+    appstream-qt = callPackage ../development/libraries/appstream/qt.nix { };
 
-      drumstick = callPackage ../development/libraries/drumstick { };
+    drumstick = callPackage ../development/libraries/drumstick { };
 
-      fcitx5-chinese-addons = callPackage ../tools/inputmethods/fcitx5/fcitx5-chinese-addons.nix { };
+    fcitx5-chinese-addons = callPackage ../tools/inputmethods/fcitx5/fcitx5-chinese-addons.nix { };
 
-      fcitx5-configtool = kdePackages.callPackage ../tools/inputmethods/fcitx5/fcitx5-configtool.nix { };
+    fcitx5-configtool = kdePackages.callPackage ../tools/inputmethods/fcitx5/fcitx5-configtool.nix { };
 
-      fcitx5-qt = callPackage ../tools/inputmethods/fcitx5/fcitx5-qt.nix { };
+    fcitx5-qt = callPackage ../tools/inputmethods/fcitx5/fcitx5-qt.nix { };
 
-      fcitx5-skk-qt = callPackage ../tools/inputmethods/fcitx5/fcitx5-skk.nix { enableQt = true; };
+    fcitx5-skk-qt = callPackage ../tools/inputmethods/fcitx5/fcitx5-skk.nix { enableQt = true; };
 
-      fcitx5-unikey = callPackage ../tools/inputmethods/fcitx5/fcitx5-unikey.nix { };
+    fcitx5-unikey = callPackage ../tools/inputmethods/fcitx5/fcitx5-unikey.nix { };
 
-      fcitx5-with-addons = callPackage ../tools/inputmethods/fcitx5/with-addons.nix { };
+    fcitx5-with-addons = callPackage ../tools/inputmethods/fcitx5/with-addons.nix { };
 
-      kdsoap = callPackage ../development/libraries/kdsoap { };
+    kdsoap = callPackage ../development/libraries/kdsoap { };
 
-      kcolorpicker = callPackage ../development/libraries/kcolorpicker { };
-      kimageannotator = callPackage ../development/libraries/kimageannotator { };
+    kcolorpicker = callPackage ../development/libraries/kcolorpicker { };
+    kimageannotator = callPackage ../development/libraries/kimageannotator { };
 
-      futuresql = callPackage ../development/libraries/futuresql { };
-      kquickimageedit = callPackage ../development/libraries/kquickimageedit { };
+    futuresql = callPackage ../development/libraries/futuresql { };
+    kquickimageedit = callPackage ../development/libraries/kquickimageedit { };
 
-      ktactilefeedback = kdePackages.callPackage ../development/libraries/ktactilefeedback { };
+    ktactilefeedback = kdePackages.callPackage ../development/libraries/ktactilefeedback { };
 
-      libiodata = callPackage ../development/libraries/libiodata { };
+    libiodata = callPackage ../development/libraries/libiodata { };
 
-      libqaccessibilityclient = callPackage ../development/libraries/libqaccessibilityclient { };
+    libqaccessibilityclient = callPackage ../development/libraries/libqaccessibilityclient { };
 
-      libqglviewer = callPackage ../development/libraries/libqglviewer { };
+    libqglviewer = callPackage ../development/libraries/libqglviewer { };
 
-      libqtpas = callPackage ../development/compilers/fpc/libqtpas.nix { };
+    libqtpas = callPackage ../development/compilers/fpc/libqtpas.nix { };
 
-      libqtdbusmock = callPackage ../development/libraries/libqtdbusmock {
-        inherit (pkgs.lomiri-qt6) cmake-extras;
-      };
+    libqtdbusmock = callPackage ../development/libraries/libqtdbusmock {
+      inherit (pkgs.lomiri-qt6) cmake-extras;
+    };
 
-      libqtdbustest = callPackage ../development/libraries/libqtdbustest {
-        inherit (pkgs.lomiri-qt6) cmake-extras;
-      };
+    libqtdbustest = callPackage ../development/libraries/libqtdbustest {
+      inherit (pkgs.lomiri-qt6) cmake-extras;
+    };
 
-      libquotient = callPackage ../development/libraries/libquotient { };
-      mlt = pkgs.mlt.override {
-        qt = qt6;
-      };
+    libquotient = callPackage ../development/libraries/libquotient { };
+    mlt = pkgs.mlt.override {
+      qt = qt6;
+    };
 
-      maplibre-native-qt = callPackage ../development/libraries/maplibre-native-qt { };
+    maplibre-native-qt = callPackage ../development/libraries/maplibre-native-qt { };
 
-      pyotherside = callPackage ../development/libraries/pyotherside { };
+    pyotherside = callPackage ../development/libraries/pyotherside { };
 
-      qca = callPackage ../development/libraries/qca {
-        inherit (qt6) qtbase qt5compat;
-      };
-      qcoro = callPackage ../development/libraries/qcoro { };
-      qcustomplot = callPackage ../development/libraries/qcustomplot { };
-      qgpgme = callPackage ../development/libraries/qgpgme { };
-      qhotkey = callPackage ../development/libraries/qhotkey { };
-      qmlbox2d = callPackage ../development/libraries/qmlbox2d { };
-      packagekit-qt = callPackage ../tools/package-management/packagekit/qt.nix { };
+    qca = callPackage ../development/libraries/qca {
+      inherit (qt6) qtbase qt5compat;
+    };
+    qcoro = callPackage ../development/libraries/qcoro { };
+    qcustomplot = callPackage ../development/libraries/qcustomplot { };
+    qgpgme = callPackage ../development/libraries/qgpgme { };
+    qhotkey = callPackage ../development/libraries/qhotkey { };
+    qmlbox2d = callPackage ../development/libraries/qmlbox2d { };
+    packagekit-qt = callPackage ../tools/package-management/packagekit/qt.nix { };
 
-      qodeassist-plugin = callPackage ../development/libraries/qodeassist-plugin { };
+    qodeassist-plugin = callPackage ../development/libraries/qodeassist-plugin { };
 
-      qt6ct = callPackage ../tools/misc/qt6ct { };
+    qt6ct = callPackage ../tools/misc/qt6ct { };
 
-      qt6gtk2 = callPackage ../tools/misc/qt6gtk2 { };
+    qt6gtk2 = callPackage ../tools/misc/qt6gtk2 { };
 
-      qt-color-widgets = callPackage ../development/libraries/qt-color-widgets { };
+    qt-color-widgets = callPackage ../development/libraries/qt-color-widgets { };
 
-      qtforkawesome = callPackage ../development/libraries/qtforkawesome { };
+    qtforkawesome = callPackage ../development/libraries/qtforkawesome { };
 
-      qtkeychain = callPackage ../development/libraries/qtkeychain { };
+    qtkeychain = callPackage ../development/libraries/qtkeychain { };
 
-      qtpbfimageplugin = callPackage ../development/libraries/qtpbfimageplugin { };
+    qtpbfimageplugin = callPackage ../development/libraries/qtpbfimageplugin { };
 
-      qtstyleplugin-kvantum = kdePackages.callPackage ../development/libraries/qtstyleplugin-kvantum { };
+    qtstyleplugin-kvantum = kdePackages.callPackage ../development/libraries/qtstyleplugin-kvantum { };
 
-      qtutilities = callPackage ../development/libraries/qtutilities { };
+    qtutilities = callPackage ../development/libraries/qtutilities { };
 
-      qt-jdenticon = callPackage ../development/libraries/qt-jdenticon { };
+    qt-jdenticon = callPackage ../development/libraries/qt-jdenticon { };
 
-      quazip = callPackage ../development/libraries/quazip { };
+    quazip = callPackage ../development/libraries/quazip { };
 
-      qscintilla = callPackage ../development/libraries/qscintilla { };
+    qscintilla = callPackage ../development/libraries/qscintilla { };
 
-      qtspell = callPackage ../development/libraries/qtspell { };
+    qtspell = callPackage ../development/libraries/qtspell { };
 
-      qwt = callPackage ../development/libraries/qwt/default.nix { };
+    qwt = callPackage ../development/libraries/qwt/default.nix { };
 
-      qxlsx = callPackage ../development/libraries/qxlsx { };
+    qxlsx = callPackage ../development/libraries/qxlsx { };
 
-      qzxing = callPackage ../development/libraries/qzxing { };
+    qzxing = callPackage ../development/libraries/qzxing { };
 
-      poppler = callPackage ../development/libraries/poppler {
-        lcms = pkgs.lcms2;
-        qt6Support = true;
-        suffix = "qt6";
-      };
+    poppler = callPackage ../development/libraries/poppler {
+      lcms = pkgs.lcms2;
+      qt6Support = true;
+      suffix = "qt6";
+    };
 
-      sailfish-access-control-plugin =
-        callPackage ../development/libraries/sailfish-access-control-plugin
-          { };
+    sailfish-access-control-plugin =
+      callPackage ../development/libraries/sailfish-access-control-plugin
+        { };
 
-      sddm-unwrapped = kdePackages.callPackage ../applications/display-managers/sddm/unwrapped.nix { };
-      sddm = kdePackages.callPackage ../applications/display-managers/sddm { };
+    sddm-unwrapped = kdePackages.callPackage ../applications/display-managers/sddm/unwrapped.nix { };
+    sddm = kdePackages.callPackage ../applications/display-managers/sddm { };
 
-      sierra-breeze-enhanced =
-        kdePackages.callPackage ../data/themes/kwin-decorations/sierra-breeze-enhanced
-          { };
+    sierra-breeze-enhanced =
+      kdePackages.callPackage ../data/themes/kwin-decorations/sierra-breeze-enhanced
+        { };
 
-      signond = callPackage ../development/libraries/signond { };
+    signond = callPackage ../development/libraries/signond { };
 
-      timed = callPackage ../applications/system/timed { };
+    timed = callPackage ../applications/system/timed { };
 
-      wayqt = callPackage ../development/libraries/wayqt { };
-    }
-    // lib.optionalAttrs config.allowAliases {
-      qwlroots = throw ''
-        'qt6Packages.qwlroots' has been removed because it has been merged into treeland upstream.
-        The upstream no longer provides it as a standalone development library.
-      ''; # Added 2025-02-07
-      waylib = throw ''
-        'qt6Packages.waylib' has been removed because it has been merged into treeland upstream.
-        The upstream no longer provides it as a standalone development library.
-      ''; # Added 2025-02-07
-    }
-  );
-}
+    wayqt = callPackage ../development/libraries/wayqt { };
+  }
+  // lib.optionalAttrs config.allowAliases {
+    qwlroots = throw ''
+      'qt6Packages.qwlroots' has been removed because it has been merged into treeland upstream.
+      The upstream no longer provides it as a standalone development library.
+    ''; # Added 2025-02-07
+    waylib = throw ''
+      'qt6Packages.waylib' has been removed because it has been merged into treeland upstream.
+      The upstream no longer provides it as a standalone development library.
+    ''; # Added 2025-02-07
+  }
+)
