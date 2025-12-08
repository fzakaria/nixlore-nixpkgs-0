From: "Petr Portnov" <mrjarviscraft+nix@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] argc: use finalAttrs
Date: Mon, 08 Dec 2025 18:10:14 +0000
Message-ID: <469053.patch.4a235ebf76f8@nixpkgs.nixlore.dev>
In-Reply-To: <469053@nixpkgs.nixlore.dev>
References: <469053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469053/commits/4a235ebf76f85f7eb4b8987b3388a5686ac4497d
X-GitHub-Login: JarvisCraft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/argc/package.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ar/argc/package.nix b/pkgs/by-name/ar/argc/package.nix
index 2a5b0cf715ad..b354e1230765 100644
--- a/pkgs/by-name/ar/argc/package.nix
+++ b/pkgs/by-name/ar/argc/package.nix
@@ -7,19 +7,20 @@
   glibcLocales,
   fetchFromGitHub,
   installShellFiles,
+  versionCheckHook,
 }:
 
 let
   canExecuteHost = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
 in
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "argc";
   version = "1.23.0";
 
   src = fetchFromGitHub {
     owner = "sigoden";
     repo = "argc";
-    rev = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-in2ymxiSZbs3wZwo/aKfu11x8SLx4OHOoa/tVxr3FyM=";
   };
 
@@ -45,6 +46,10 @@ rustPlatform.buildRustPackage rec {
     LOCALE_ARCHIVE = "${glibcLocales}/lib/locale/locale-archive";
   };
 
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--argc-version";
+
   passthru = {
     tests = {
       cross =
@@ -63,7 +68,7 @@ rustPlatform.buildRustPackage rec {
     description = "Command-line options, arguments and sub-commands parser for bash";
     mainProgram = "argc";
     homepage = "https://github.com/sigoden/argc";
-    changelog = "https://github.com/sigoden/argc/releases/tag/v${version}";
+    changelog = "https://github.com/sigoden/argc/releases/tag/v${finalAttrs.version}";
     license = with lib.licenses; [
       mit
       # or
@@ -71,4 +76,4 @@ rustPlatform.buildRustPackage rec {
     ];
     maintainers = [ lib.maintainers.progrm_jarvis ];
   };
-}
+})
