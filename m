From: "Aleksey Sidorov" <sauron1987@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] guitarix: fix cross compilation
Date: Sun, 15 Feb 2026 10:32:10 +0000
Message-ID: <490622.patch.b684d931f5e2@nixpkgs.nixlore.dev>
In-Reply-To: <490622@nixpkgs.nixlore.dev>
References: <490622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490622/commits/b684d931f5e2daa5a952a3d14aeaf2a01b103b20
X-GitHub-Login: alekseysidorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/guitarix/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/guitarix/default.nix b/pkgs/applications/audio/guitarix/default.nix
index 54ff0ff5538c..2ab5af715005 100644
--- a/pkgs/applications/audio/guitarix/default.nix
+++ b/pkgs/applications/audio/guitarix/default.nix
@@ -56,6 +56,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   sourceRoot = "${finalAttrs.src.name}/trunk";
 
+  strictDeps = true;
+
   nativeBuildInputs = [
     gettext
     hicolor-icon-theme
@@ -64,6 +66,8 @@ stdenv.mkDerivation (finalAttrs: {
     python3
     wafHook
     wrapGAppsHook3
+    faust
+    sassc
   ];
 
   buildInputs = [
@@ -72,7 +76,6 @@ stdenv.mkDerivation (finalAttrs: {
     boost
     curl
     eigen
-    faust
     fftw
     glib
     glib-networking.out
@@ -87,7 +90,6 @@ stdenv.mkDerivation (finalAttrs: {
     lilv
     lrdf
     lv2
-    sassc
     serd
     sord
     sratom
@@ -102,6 +104,7 @@ stdenv.mkDerivation (finalAttrs: {
     "--enable-nls"
     "--install-roboto-font"
   ]
+  ++ optional (!stdenv.hostPlatform.isx86) "--disable-sse"
   ++ optional optimizationSupport "--optimization";
 
   env.NIX_CFLAGS_COMPILE = toString [ "-fpermissive" ];
