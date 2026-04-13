From: "Jost Alemann" <alemann@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] treewide: pin zig to zig_0_15
Date: Mon, 13 Apr 2026 20:40:39 +0000
Message-ID: <509719.patch.aa8e7907457f@nixpkgs.nixlore.dev>
In-Reply-To: <509719@nixpkgs.nixlore.dev>
References: <509719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509719/commits/aa8e7907457f8d2555568a2ece20a8448540a611
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

targeting packages that depend on zig 0.15.x:
use zig_0_15 instead of zig to explicitly state required zig version
---
 .../vim/plugins/non-generated/fff-nvim/default.nix        | 4 ++--
 pkgs/by-name/at/attyx/package.nix                         | 4 ++--
 pkgs/by-name/fa/fast-cli-zig/package.nix                  | 8 ++++----
 pkgs/by-name/ox/oxwm/package.nix                          | 4 ++--
 pkgs/by-name/pk/pkl-lsp/package.nix                       | 6 +++---
 pkgs/by-name/zi/zigfetch/package.nix                      | 6 +++---
 pkgs/by-name/zs/zsnow/package.nix                         | 4 ++--
 7 files changed, 18 insertions(+), 18 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/non-generated/fff-nvim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/fff-nvim/default.nix
index dc0ccce421d1..6bd7b2f4aca2 100644
--- a/pkgs/applications/editors/vim/plugins/non-generated/fff-nvim/default.nix
+++ b/pkgs/applications/editors/vim/plugins/non-generated/fff-nvim/default.nix
@@ -5,7 +5,7 @@
   nix-update-script,
   openssl,
   perl,
-  zig,
+  zig_0_15,
   pkg-config,
   stdenv,
   vimUtils,
@@ -59,7 +59,7 @@ let
       # Allow undefined symbols on Darwin - they will be provided by Neovim's LuaJIT runtime
       RUSTFLAGS = lib.optionalString stdenv.hostPlatform.isDarwin "-C link-arg=-undefined -C link-arg=dynamic_lookup";
 
-      ZIG = lib.getExe zig; # zlob requires zig
+      ZIG = lib.getExe zig_0_15; # zlob requires zig
     };
   };
 in
diff --git a/pkgs/by-name/at/attyx/package.nix b/pkgs/by-name/at/attyx/package.nix
index e19a3ddb5de1..1d286c3813d8 100644
--- a/pkgs/by-name/at/attyx/package.nix
+++ b/pkgs/by-name/at/attyx/package.nix
@@ -5,7 +5,7 @@
   callPackage,
 
   pkg-config,
-  zig,
+  zig_0_15,
 
   fontconfig,
   freetype,
@@ -31,7 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     pkg-config
-    zig
+    zig_0_15
   ];
 
   buildInputs = [
diff --git a/pkgs/by-name/fa/fast-cli-zig/package.nix b/pkgs/by-name/fa/fast-cli-zig/package.nix
index 84d25dbf3544..fa512842d3c2 100644
--- a/pkgs/by-name/fa/fast-cli-zig/package.nix
+++ b/pkgs/by-name/fa/fast-cli-zig/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  zig,
+  zig_0_15,
 }:
 stdenv.mkDerivation (finalAttrs: {
   # fast-cli existed, was removed as noted in aliasses.nix on 2025-11-17. Consider to rename this package after 1 to 2 releases of nixos
@@ -16,12 +16,12 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-KKjxKQHiSYMaGCfX1+h6DQ809xHh9Yfv8B4PXvr3CwQ=";
   };
 
-  zigDeps = zig.fetchDeps {
+  zigDeps = zig_0_15.fetchDeps {
     inherit (finalAttrs) src pname version;
     hash = "sha256-89ig8lO5Yb9qFlJ1yL3NDDfKeZDl/CeM6qFxT40eOf8=";
   };
 
-  nativeBuildInputs = [ zig.hook ];
+  nativeBuildInputs = [ zig_0_15.hook ];
 
   postConfigure = ''
     ln -s ${finalAttrs.zigDeps} "$ZIG_GLOBAL_CACHE_DIR/p"
@@ -37,6 +37,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ dwt ];
     mainProgram = "fast-cli";
-    inherit (zig.meta) platforms;
+    inherit (zig_0_15.meta) platforms;
   };
 })
diff --git a/pkgs/by-name/ox/oxwm/package.nix b/pkgs/by-name/ox/oxwm/package.nix
index 89fa968e1bdb..c6872949943b 100644
--- a/pkgs/by-name/ox/oxwm/package.nix
+++ b/pkgs/by-name/ox/oxwm/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  zig,
+  zig_0_15,
   pkg-config,
   libx11,
   libxft,
@@ -24,7 +24,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   nativeBuildInputs = [
-    zig.hook
+    zig_0_15.hook
     pkg-config
   ];
 
diff --git a/pkgs/by-name/pk/pkl-lsp/package.nix b/pkgs/by-name/pk/pkl-lsp/package.nix
index b3645dbbe16a..30baa5d1030e 100644
--- a/pkgs/by-name/pk/pkl-lsp/package.nix
+++ b/pkgs/by-name/pk/pkl-lsp/package.nix
@@ -7,7 +7,7 @@
   makeBinaryWrapper,
   nix-update-script,
   versionCheckHook,
-  zig,
+  zig_0_15,
 }:
 
 let
@@ -52,7 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail 'val jdkVersion: Int = 22' \
                      'val jdkVersion: Int = ${lib.versions.major jdk.version}' \
       --replace-fail 'val executable: Path get() = installDir.resolve(if (os.isWindows) "zig.exe" else "zig")' \
-                     'val executable: Path get() = java.nio.file.Path.of("${lib.getExe zig}")' \
+                     'val executable: Path get() = java.nio.file.Path.of("${lib.getExe zig_0_15}")' \
 
     substituteInPlace build.gradle.kts \
       --replace-fail 'dependsOn(setupTreeSitterRepo)' "" \
@@ -79,7 +79,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     gradleOverlay
     makeBinaryWrapper
-    zig
+    zig_0_15
   ];
 
   mitmCache = gradle.fetchDeps {
diff --git a/pkgs/by-name/zi/zigfetch/package.nix b/pkgs/by-name/zi/zigfetch/package.nix
index 7b30fbe27fe4..dd8dd632c55a 100644
--- a/pkgs/by-name/zi/zigfetch/package.nix
+++ b/pkgs/by-name/zi/zigfetch/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  zig,
+  zig_0_15,
   pciutils,
   apple-sdk,
   replaceVars,
@@ -27,7 +27,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   nativeBuildInputs = [
-    zig
+    zig_0_15
   ];
 
   buildInputs = [
@@ -43,6 +43,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ heisfer ];
     mainProgram = "zigfetch";
-    inherit (zig.meta) platforms;
+    inherit (zig_0_15.meta) platforms;
   };
 })
diff --git a/pkgs/by-name/zs/zsnow/package.nix b/pkgs/by-name/zs/zsnow/package.nix
index 61f5488d0e20..72a118b686ba 100644
--- a/pkgs/by-name/zs/zsnow/package.nix
+++ b/pkgs/by-name/zs/zsnow/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  zig,
+  zig_0_15,
   stdenv,
   fetchFromGitHub,
   pkg-config,
@@ -29,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   nativeBuildInputs = [
-    zig
+    zig_0_15
     pkg-config
     wayland-scanner
   ];
