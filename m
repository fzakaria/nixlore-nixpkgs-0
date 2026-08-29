From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] verifyDesktopItemsHook: add tests
Date: Sat, 29 Aug 2026 12:46:13 +0000
Message-ID: <557684.patch.92ab88ee2f49@nixpkgs.nixlore.dev>
In-Reply-To: <557684@nixpkgs.nixlore.dev>
References: <557684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557684/commits/92ab88ee2f49e6175d9df3ed302ea43352cfa98a
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ve/verifyDesktopItemsHook/package.nix     |   3 +
 .../ve/verifyDesktopItemsHook/test.nix        | 122 ++++++++++++++++++
 2 files changed, 125 insertions(+)
 create mode 100644 pkgs/by-name/ve/verifyDesktopItemsHook/test.nix

diff --git a/pkgs/by-name/ve/verifyDesktopItemsHook/package.nix b/pkgs/by-name/ve/verifyDesktopItemsHook/package.nix
index 5e8ddf703949..72797a70f008 100644
--- a/pkgs/by-name/ve/verifyDesktopItemsHook/package.nix
+++ b/pkgs/by-name/ve/verifyDesktopItemsHook/package.nix
@@ -2,6 +2,7 @@
   lib,
   makeSetupHook,
   buildPackages,
+  callPackage,
 }:
 
 makeSetupHook {
@@ -12,6 +13,8 @@ makeSetupHook {
     standardIconNames = ./standard-icon-names.txt;
   };
 
+  passthru.tests.default = callPackage ./test.nix { };
+
   meta = {
     description = "Verify that installed desktop items reference an existing executable and icon";
     maintainers = with lib.maintainers; [ h7x4 ];
diff --git a/pkgs/by-name/ve/verifyDesktopItemsHook/test.nix b/pkgs/by-name/ve/verifyDesktopItemsHook/test.nix
new file mode 100644
index 000000000000..ce7e8ec80250
--- /dev/null
+++ b/pkgs/by-name/ve/verifyDesktopItemsHook/test.nix
@@ -0,0 +1,122 @@
+{
+  lib,
+  stdenvNoCC,
+  linkFarm,
+  makeDesktopItem,
+  copyDesktopItems,
+  verifyDesktopItemsHook,
+  testers,
+}:
+
+let
+
+  mkTestDrv =
+    variant:
+    let
+      desktopItem = makeDesktopItem {
+        name = "mytool";
+        desktopName = "My Tool";
+        exec =
+          {
+            badExec = "/usr/bin/mytool";
+            noExec = null;
+          }
+          .${variant} or "mytool";
+        icon =
+          {
+            badIcon = "/usr/share/icons/hicolor/256x256/apps/mytool.png";
+            standardIcon = "utilities-terminal";
+            noIcon = null;
+          }
+          .${variant} or "mytool";
+      };
+
+      binDir = if variant == "goodSbin" then "sbin" else "bin";
+    in
+    stdenvNoCC.mkDerivation {
+      name = "verify-desktop-items-hook-test-${variant}";
+
+      dontUnpack = true;
+      doInstallCheck = true;
+
+      nativeBuildInputs = [
+        copyDesktopItems
+        verifyDesktopItemsHook
+      ];
+
+      desktopItems = lib.optional (
+        !lib.elem variant [
+          "badSyntax"
+          "badValues"
+          "noItems"
+        ]
+      ) desktopItem;
+
+      verifyDesktopItemsSkip = lib.optional (variant == "skip") "broken.desktop";
+
+      installPhase = ''
+        mkdir -p $out/${binDir} "$out/share/icons/hicolor/256x256/apps"
+        echo '#!/bin/sh' > "$out/${binDir}/mytool"
+        chmod +x "$out/${binDir}/mytool"
+        touch "$out/share/icons/hicolor/256x256/apps/mytool.png"
+      ''
+      + lib.optionalString (variant == "badSyntax") ''
+        mkdir -p $out/share/applications
+        cat > $out/share/applications/broken.desktop <<'DESKTOP'
+        [Desktop Entry
+        Type=Application
+        Name=Broken
+        Exec=mytool
+        DESKTOP
+      ''
+      + lib.optionalString (variant == "badValues" || variant == "skip") ''
+        mkdir -p $out/share/applications
+        cat > $out/share/applications/broken.desktop <<'DESKTOP'
+        [Desktop Entry]
+        Type=NotAValidType
+        Name=Broken
+        Exec=mytool
+        DESKTOP
+      ''
+      + ''
+        runHook postInstall
+      '';
+    };
+in
+linkFarm "verify-desktop-items-hook-tests" {
+  good = mkTestDrv "good";
+  goodSbin = mkTestDrv "goodSbin";
+  noExec = mkTestDrv "noExec";
+  noIcon = mkTestDrv "noIcon";
+  noItems = mkTestDrv "noItems";
+  skip = mkTestDrv "skip";
+  standardIcon = mkTestDrv "standardIcon";
+
+  badExec = testers.testBuildFailure' {
+    drv = mkTestDrv "badExec";
+    expectedBuilderLogEntries = [
+      "Exec command '/usr/bin/mytool' referenced"
+    ];
+  };
+
+  badIcon = testers.testBuildFailure' {
+    drv = mkTestDrv "badIcon";
+    expectedBuilderLogEntries = [
+      "Icon '/usr/share/icons/hicolor/256x256/apps/mytool.png' referenced"
+    ];
+  };
+
+  badSyntax = testers.testBuildFailure' {
+    drv = mkTestDrv "badSyntax";
+    expectedBuilderLogEntries = [
+      "is not a comment, a group or an entry"
+    ];
+  };
+
+  badValues = testers.testBuildFailure' {
+    drv = mkTestDrv "badValues";
+    expectedBuilderLogEntries = [
+      "is not a registered type value"
+    ];
+  };
+}
