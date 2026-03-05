From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] isa-l: 2.31.1 -> 2.32.0
Date: Thu, 05 Mar 2026 21:16:23 +0000
Message-ID: <496991.patch.b06c676a4bd4@nixpkgs.nixlore.dev>
In-Reply-To: <496991@nixpkgs.nixlore.dev>
References: <496991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496991/commits/b06c676a4bd4f235abdf376cbf391ba0fd74b6e4
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/intel/isa-l/compare/v2.31.1...v2.32.0

Changelog: https://github.com/intel/isa-l/releases/tag/v2.32.0
---
 pkgs/by-name/is/isa-l/package.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/is/isa-l/package.nix b/pkgs/by-name/is/isa-l/package.nix
index 220948ac4eb4..22bdfce4ef02 100644
--- a/pkgs/by-name/is/isa-l/package.nix
+++ b/pkgs/by-name/is/isa-l/package.nix
@@ -18,13 +18,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "isa-l";
-  version = "2.31.1";
+  version = "2.32.0";
 
   src = fetchFromGitHub {
     owner = "intel";
     repo = "isa-l";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-pv0Aq1Yp/NkGN7KXJ4oQMSG36k5v9YnsELuATl86Zp4=";
+    hash = "sha256-LvxAlyBUSYEVLrMGcLii7bGvN1GZY/noYRSrBqsGiMI=";
   };
 
   nativeBuildInputs = [
@@ -32,14 +32,17 @@ stdenv.mkDerivation (finalAttrs: {
     autoreconfHook
   ];
 
+  # configure.ac has two code paths for assembler detection:
+  # 1. When AS is unset: searches for nasm and tests with correct nasm syntax
+  # 2. When AS is set: tests with yasm-style syntax that nasm rejects
+  # AM_PROG_AS sets AS=as, so we must unset it to use path 1.
   preConfigure = ''
-    export AS=nasm
+    unset AS
   '';
 
   nativeInstallCheckInputs = [
     versionCheckHook
   ];
-  versionCheckProgram = "${placeholder "out"}/bin/igzip";
   doInstallCheck = true;
 
   passthru = {
