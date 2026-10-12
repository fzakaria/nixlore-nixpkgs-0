From: "IllustratedMan-code" <davidalewis00@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gtksourceview{4,5}: Prevents timeout of gtksourceview build when resources are contested
Date: Mon, 12 Oct 2026 13:32:02 +0000
Message-ID: <573199.patch.dacd30f5c4c0@nixpkgs.nixlore.dev>
In-Reply-To: <573199@nixpkgs.nixlore.dev>
References: <573199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573199/commits/dacd30f5c4c0fff5e719a9ad5a7ac8ba7047c213
X-GitHub-Login: IllustratedMan-code
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gtksourceview/4.x.nix | 2 +-
 pkgs/development/libraries/gtksourceview/5.x.nix | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/gtksourceview/4.x.nix b/pkgs/development/libraries/gtksourceview/4.x.nix
index 74c2c68efada..aea98135d41b 100644
--- a/pkgs/development/libraries/gtksourceview/4.x.nix
+++ b/pkgs/development/libraries/gtksourceview/4.x.nix
@@ -112,7 +112,7 @@ stdenv.mkDerivation (finalAttrs: {
     XDG_DATA_DIRS="$XDG_DATA_DIRS:${shared-mime-info}/share" \
     xvfb-run -s '-screen 0 800x600x24' dbus-run-session \
       --config-file=${dbus}/share/dbus-1/session.conf \
-      meson test --no-rebuild --print-errorlogs
+      meson test --no-rebuild --print-errorlogs --timeout-multiplier=0
 
     runHook postCheck
   '';
diff --git a/pkgs/development/libraries/gtksourceview/5.x.nix b/pkgs/development/libraries/gtksourceview/5.x.nix
index e75b616bbb55..fd60f48350d7 100644
--- a/pkgs/development/libraries/gtksourceview/5.x.nix
+++ b/pkgs/development/libraries/gtksourceview/5.x.nix
@@ -95,7 +95,7 @@ stdenv.mkDerivation (finalAttrs: {
       GTK_A11Y=none \
       xvfb-run -s '-screen 0 800x600x24' dbus-run-session \
         --config-file=${dbus}/share/dbus-1/session.conf \
-        meson test --no-rebuild --print-errorlogs
+        meson test --no-rebuild --print-errorlogs --timeout-multiplier=0
 
     runHook postCheck
   '';
