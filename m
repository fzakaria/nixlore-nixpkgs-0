From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] artalk: 2.9.1 -> 2.10.0
Date: Sat, 25 Jul 2026 10:00:13 +0000
Message-ID: <545556.patch.ee9841f756ac@nixpkgs.nixlore.dev>
In-Reply-To: <545556@nixpkgs.nixlore.dev>
References: <545556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545556/commits/ee9841f756ac59007372720e336c75708829badb
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2611.section.md   |  5 +++++
 pkgs/by-name/ar/artalk/frontend.nix           |  8 +++++++-
 pkgs/by-name/ar/artalk/package.nix            | 19 ++++++++++++++-----
 3 files changed, 26 insertions(+), 6 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 2b7750602776..17f0d16f38e8 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -62,6 +62,11 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
+- Artalk has been updated to 2.10.0. Its default configuration and data
+  directory discovery changed; see the [upstream migration
+  guide](https://artalk.js.org/en/guide/releases/v2.10.0.html) when invoking
+  `artalk` directly. The `services.artalk` module is unaffected.
+
 - `boot.vesa` has been removed. It was deprecated in 2020 because Xorg now works better with kernel modesetting. If you still need the legacy VESA 800x600 fallback, set `boot.kernelParams = [ "vga=0x317" "nomodeset" ];` directly.
 
 - `authentik` has been updated to 2026.5.3, which changes the default listen address from `0.0.0.0` to `[::]`.
diff --git a/pkgs/by-name/ar/artalk/frontend.nix b/pkgs/by-name/ar/artalk/frontend.nix
index 06a994fe568a..fa2c51e4bca9 100644
--- a/pkgs/by-name/ar/artalk/frontend.nix
+++ b/pkgs/by-name/ar/artalk/frontend.nix
@@ -1,4 +1,5 @@
 {
+  lib,
   stdenvNoCC,
   nodejs,
   pnpmConfigHook,
@@ -22,13 +23,18 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     inherit (finalAttrs) pname version src;
     pnpm = pnpm_10;
     fetcherVersion = 4;
-    hash = "sha256-RSz/bx8/BAqLZH3/yQ6/H/nnwGvcCg8EzIEJ4/xkQgQ=";
+    hash = "sha256-rs3isWKlV+RGA3shYZZpNImn9xJ67vpXoJmQoO6y2cE=";
   };
 
+  # vite-plugin-checker spawns a chokidar watcher during the build, which on
+  # Darwin exhausts the file descriptor limit with native fs.watch.
+  env.CHOKIDAR_USEPOLLING = lib.optionalString stdenvNoCC.hostPlatform.isDarwin "true";
+
   buildPhase = ''
     runHook preBuild
 
     pnpm build:all
+    pnpm build:plugin-kit
     pnpm build:auth
 
     runHook postBuild
diff --git a/pkgs/by-name/ar/artalk/package.nix b/pkgs/by-name/ar/artalk/package.nix
index 1735181981c3..faed451e3bc2 100644
--- a/pkgs/by-name/ar/artalk/package.nix
+++ b/pkgs/by-name/ar/artalk/package.nix
@@ -4,23 +4,24 @@
   callPackage,
   fetchFromGitHub,
   installShellFiles,
-  versionCheckHook,
   stdenv,
   nixosTests,
+  versionCheckHook,
+  nix-update-script,
 }:
 
 buildGoModule (finalAttrs: {
   pname = "artalk";
-  version = "2.9.1";
+  version = "2.10.0";
 
   src = fetchFromGitHub {
     owner = "ArtalkJS";
     repo = "artalk";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-gzagE3muNpX/dwF45p11JAN9ElsGXNFQ3fCvF1QhvdU=";
+    hash = "sha256-gtWnXRDGFjpw9W1ze6fBn/WXMQStqeyQpQHTr3wu5AU=";
   };
 
-  vendorHash = "sha256-oAqYQzOUjly97H5L5PQ9I2SO2KqiUVxdJA+eoPrHD6Q=";
+  vendorHash = "sha256-xSIkJKlWGbdBlez7jPaoeHuYbyO+2237sZ/yxjUcHf8=";
 
   ldflags = [
     "-s"
@@ -30,8 +31,13 @@ buildGoModule (finalAttrs: {
     cp -r ${finalAttrs.passthru.frontend}/* ./public
   '';
 
+  env.CGO_ENABLED = 0;
+
   nativeBuildInputs = [ installShellFiles ];
 
+  # TestAuthSSOExchange
+  __darwinAllowLocalNetworking = true;
+
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
     installShellCompletion --cmd artalk \
       --bash <($out/bin/artalk completion bash) \
@@ -41,13 +47,16 @@ buildGoModule (finalAttrs: {
 
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
-  versionCheckProgramArg = "-v";
+  versionCheckProgramArg = "version";
+  versionCheckKeepEnvironment = [ "XDG_DATA_HOME" ];
+  preVersionCheck = "XDG_DATA_HOME=$TMPDIR";
 
   passthru = {
     tests = {
       inherit (nixosTests) artalk;
     };
     frontend = callPackage ./frontend.nix { artalk = finalAttrs.finalPackage; };
+    updateScript = nix-update-script { extraArgs = [ "--subpackage=frontend" ]; };
   };
 
   meta = {
