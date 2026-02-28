From: "tonybanters" <tonybanters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] oxwm: 0.9.0 -> 0.11.3
Date: Sat, 28 Feb 2026 07:42:09 +0000
Message-ID: <495120.patch.6bf1ce5c115b@nixpkgs.nixlore.dev>
In-Reply-To: <495120@nixpkgs.nixlore.dev>
References: <495120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495120/commits/6bf1ce5c115bfbf5e2d1cd98ed56648266f3a6bb
X-GitHub-Login: tonybanters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ox/oxwm/package.nix | 32 ++++++++++++++++++++------------
 1 file changed, 20 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/ox/oxwm/package.nix b/pkgs/by-name/ox/oxwm/package.nix
index 9f33f1a1b745..89fa968e1bdb 100644
--- a/pkgs/by-name/ox/oxwm/package.nix
+++ b/pkgs/by-name/ox/oxwm/package.nix
@@ -1,34 +1,38 @@
 {
   lib,
-  rustPlatform,
+  stdenv,
   fetchFromGitHub,
+  zig,
   pkg-config,
   libx11,
   libxft,
-  libxrender,
+  libxinerama,
+  lua5_4,
   freetype,
   fontconfig,
-  versionCheckHook,
+  writableTmpDirAsHomeHook,
 }:
-rustPlatform.buildRustPackage (finalAttrs: {
+stdenv.mkDerivation (finalAttrs: {
   pname = "oxwm";
-  version = "0.9.0";
+  version = "0.11.3";
 
   src = fetchFromGitHub {
     owner = "tonybanters";
     repo = "oxwm";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-zVYYRGe5ZIR1AJgKZi9s403NKM7hKAqhEbNWYSkgpT0=";
+    hash = "sha256-W6muqajSk9UR646ZmLkx/wWfiaWLo+d1lJMiLm82NC8=";
   };
 
-  cargoHash = "sha256-Rs8eGR8WY7qOPM0rfu6lTNDl6TVMR+rrIc6Ub+M7vfs=";
-
-  nativeBuildInputs = [ pkg-config ];
+  nativeBuildInputs = [
+    zig.hook
+    pkg-config
+  ];
 
   buildInputs = [
     libx11
     libxft
-    libxrender
+    libxinerama
+    lua5_4
     freetype
     fontconfig
   ];
@@ -36,8 +40,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # tests require a running X server
   doCheck = false;
 
-  nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
+  versionCheckProgramArg = "--version";
+  versionCheckKeepEnvironment = [ "HOME" ];
+  nativeInstallCheckInputs = [
+    writableTmpDirAsHomeHook
+  ];
 
   postInstall = ''
     install -Dm644 resources/oxwm.desktop -t $out/share/xsessions
@@ -48,7 +56,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   passthru.providedSessions = [ "oxwm" ];
 
   meta = {
-    description = "Dynamic window manager written in Rust, inspired by dwm";
+    description = "Dynamic window manager written in Zig, inspired by dwm";
     homepage = "https://github.com/tonybanters/oxwm";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ tonybanters ];
