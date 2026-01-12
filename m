From: "Karol Broda" <karol.broda@titanom.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] hytale-launcher: add launcher run script, remove temurin-bin-25
Date: Mon, 12 Jan 2026 14:27:57 +0000
Message-ID: <479368.patch.c2232b19a969@nixpkgs.nixlore.dev>
In-Reply-To: <479368@nixpkgs.nixlore.dev>
References: <479368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479368/commits/c2232b19a96921021e63107787e8f912ba5520a7
X-GitHub-Login: karol-broda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hytale-launcher/package.nix | 20 +++++++++++++++++---
 1 file changed, 17 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hy/hytale-launcher/package.nix b/pkgs/by-name/hy/hytale-launcher/package.nix
index 23846db7aa44..9437de44f663 100644
--- a/pkgs/by-name/hy/hytale-launcher/package.nix
+++ b/pkgs/by-name/hy/hytale-launcher/package.nix
@@ -14,7 +14,6 @@
   glib,
   webkitgtk_4_1,
   xdg-utils,
-  temurin-bin-25,
   libGL,
   alsa-lib,
   udev,
@@ -56,6 +55,22 @@ let
     stripRoot = false;
   };
 
+  launcherRunScript = writeScript "hytale-launcher-run" ''
+    #!/bin/bash
+    LAUNCHER_DIR="$HOME/.local/share/Hytale/bin"
+    LAUNCHER_BIN="$LAUNCHER_DIR/hytale-launcher"
+    NIX_BIN="${src}/hytale-launcher"
+    NIX_STORE_PATH_FILE="$LAUNCHER_DIR/.nix-store-path"
+
+    if [[ ! -f "$LAUNCHER_BIN" ]] || [[ "$(cat "$NIX_STORE_PATH_FILE" 2>/dev/null)" != "$NIX_BIN" ]]; then
+      mkdir -p "$LAUNCHER_DIR"
+      cp "$NIX_BIN" "$LAUNCHER_BIN"
+      echo "$NIX_BIN" > "$NIX_STORE_PATH_FILE"
+    fi
+
+    exec "$LAUNCHER_BIN" "$@"
+  '';
+
   fhsEnv = buildFHSEnv {
     pname = "hytale-launcher";
     version = finalVersion;
@@ -87,7 +102,7 @@ let
       stdenv.cc.cc.lib
     ];
 
-    runScript = "${src}/hytale-launcher";
+    runScript = "${launcherRunScript}";
 
     extraBwrapArgs = [
       "--setenv __NV_DISABLE_EXPLICIT_SYNC 1"
@@ -95,7 +110,6 @@ let
       # taken from the flatpak at https://launcher.hytale.com/builds/release/linux/amd64/hytale-launcher-latest.flatpak
       "--setenv WEBKIT_DISABLE_COMPOSITING_MODE 1"
       "--setenv DESKTOP_STARTUP_ID com.hypixel.HytaleLauncher"
-      "--setenv JAVA_HOME ${temurin-bin-25}"
     ];
 
     extraInstallCommands = ''
