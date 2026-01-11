From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] to-html: add runtime dependencies
Date: Sun, 11 Jan 2026 16:38:28 +0000
Message-ID: <479085.patch.eefad8f0fe45@nixpkgs.nixlore.dev>
In-Reply-To: <479085@nixpkgs.nixlore.dev>
References: <479085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479085/commits/eefad8f0fe45a5b94745c69a1d67ecefacc90625
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use `wrapProgram` to add `script` and `which` to `PATH`
---
 pkgs/by-name/to/to-html/package.nix | 24 +++++++++++++++++++-----
 1 file changed, 19 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/to/to-html/package.nix b/pkgs/by-name/to/to-html/package.nix
index 349a81d25f93..8a2d83ae0106 100644
--- a/pkgs/by-name/to/to-html/package.nix
+++ b/pkgs/by-name/to/to-html/package.nix
@@ -2,17 +2,20 @@
   lib,
   fetchFromGitHub,
   installShellFiles,
+  makeWrapper,
   rustPlatform,
+  unixtools,
+  which,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   version = "0.1.6";
   pname = "to-html";
 
   src = fetchFromGitHub {
     owner = "Aloso";
     repo = "to-html";
-    rev = "v${version}";
+    rev = "v${finalAttrs.version}";
     hash = "sha256-eNFt9/yK4oHOspNM8PMTewhx8APaHzmgNdrWqrUuQSU=";
   };
 
@@ -21,21 +24,32 @@ rustPlatform.buildRustPackage rec {
   # Requires external resources
   doCheck = false;
 
-  nativeBuildInputs = [ installShellFiles ];
+  nativeBuildInputs = [
+    installShellFiles
+    makeWrapper
+  ];
 
   postInstall = ''
     installShellCompletion \
       $releaseDir/build/to-html-*/out/to-html.{bash,fish} \
       --zsh $releaseDir/build/to-html-*/out/_to-html
+
+    wrapProgram $out/bin/to-html \
+      --suffix PATH : ${
+        lib.makeBinPath [
+          unixtools.script
+          which
+        ]
+      }
   '';
 
   meta = {
     description = "Terminal wrapper for rendering a terminal on a website by converting ANSI escape sequences to HTML";
     mainProgram = "to-html";
     homepage = "https://github.com/Aloso/to-html";
-    changelog = "https://github.com/Aloso/to-html/blob/${src.rev}/CHANGELOG.md";
+    changelog = "https://github.com/Aloso/to-html/blob/${finalAttrs.src.rev}/CHANGELOG.md";
     license = lib.licenses.mit;
     platforms = lib.platforms.all;
     maintainers = with lib.maintainers; [ icewind1991 ];
   };
-}
+})
