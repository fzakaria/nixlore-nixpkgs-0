From: "drazere" <78786391+drazere@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] sunshine: fix build dependencies
Date: Tue, 16 Jun 2026 08:25:08 +0000
Message-ID: <532231.patch.bc95cc3634fc@nixpkgs.nixlore.dev>
In-Reply-To: <532231@nixpkgs.nixlore.dev>
References: <532231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532231/commits/bc95cc3634fca45dbcb10cce926774b6752b6c3f
X-GitHub-Login: drazere
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* add shaderc to nativeBuildInputs to provide glslc during build
* add pipewire to buildInputs to satisfy libpipewire-0.3 detection
* update source and npm dependency hashes for the current Sunshine release

Tested with:

* nix build .#sunshine
* nix run .#sunshine
---
 pkgs/by-name/su/sunshine/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/su/sunshine/package.nix b/pkgs/by-name/su/sunshine/package.nix
index 7792ce8c8061..2e51f97bedbc 100644
--- a/pkgs/by-name/su/sunshine/package.nix
+++ b/pkgs/by-name/su/sunshine/package.nix
@@ -59,6 +59,8 @@
   fetchurl,
   runCommand,
   python3Packages,
+  shaderc,
+  pipewire,
 }:
 let
   inherit (stdenv.hostPlatform) isDarwin isLinux;
@@ -85,7 +87,7 @@ stdenv'.mkDerivation (finalAttrs: {
     owner = "LizardByte";
     repo = "Sunshine";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-nkO0gBtn4Ck7pGGXjrPOYYxHiMdRkVAVGEVJc6CU3kA=";
+    hash = "sha256-3yuhOyW1Rqz4ddZ40z2ZzpAReZQFva0SL595XrnFB60=";
     fetchSubmodules = true;
   };
 
@@ -96,7 +98,7 @@ stdenv'.mkDerivation (finalAttrs: {
     # FIXME: recompute against upstream's package-lock.json for this release.
     # e.g.: nix run nixpkgs#prefetch-npm-deps -- package-lock.json
     # (or build once with lib.fakeHash and copy the hash nix reports)
-    npmDepsHash = "sha256-k2uvsTGPXDeqyv/Av+9eKQJYFJLi7LAt9s7DmpPTcYk=";
+    npmDepsHash = "sha256-YnNnuAdj/S5LGNytqIsmCApIec8DTWKF6VIJ7AXUctU=";
 
     installPhase = ''
       runHook preInstall
@@ -145,6 +147,7 @@ stdenv'.mkDerivation (finalAttrs: {
     gladPython
     makeWrapper
     qt6.wrapQtAppsHook
+    shaderc
   ]
   ++ lib.optionals isLinux [
     wayland-scanner
@@ -166,6 +169,7 @@ stdenv'.mkDerivation (finalAttrs: {
     libopus
     qt6.qtbase
     qt6.qtsvg
+    pipewire
   ]
   ++ lib.optionals isLinux [
     avahi
