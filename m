From: "Anders Kaseorg" <andersk@mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] t3code: Correct desktop item names, startupWMClass, mimeTypes
Date: Thu, 05 Nov 2026 06:56:54 +0000
Message-ID: <583488.patch.bb6d16f31c14@nixpkgs.nixlore.dev>
In-Reply-To: <583488@nixpkgs.nixlore.dev>
References: <583488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583488/commits/bb6d16f31c14ece18f2b3fb55b60b7b958615ec1
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/pingdotgg/t3code/blob/v0.1.7/apps/desktop/scripts/electron-launcher.mjs#L16-L20

Signed-off-by: Anders Kaseorg <andersk@mit.edu>
---
 pkgs/by-name/t3/t3code/unwrapped.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/t3/t3code/unwrapped.nix b/pkgs/by-name/t3/t3code/unwrapped.nix
index e5f14a2a5268..5ea5c77e1221 100644
--- a/pkgs/by-name/t3/t3code/unwrapped.nix
+++ b/pkgs/by-name/t3/t3code/unwrapped.nix
@@ -28,7 +28,7 @@
 stdenv.mkDerivation (
   finalAttrs:
   let
-    appName = "T3 Code (Alpha)";
+    appName = "T3 Code (Beta)";
     electron = electron_44;
     # Upstream package.json requires Node.js 26; the nixpkgs default is still 24.
     nodejs = nodejs_26;
@@ -213,14 +213,15 @@ stdenv.mkDerivation (
 
     desktopItems = [
       (makeDesktopItem {
-        name = "t3code";
+        name = "com.t3tools.T3Code";
         desktopName = appName;
         comment = "Minimal web GUI for coding agents";
         exec = "t3code-desktop %U";
         terminal = false;
         icon = "t3code";
-        startupWMClass = "t3code";
+        startupWMClass = "com.t3tools.T3Code";
         categories = [ "Development" ];
+        mimeTypes = [ "x-scheme-handler/t3code" ];
       })
     ];
 
