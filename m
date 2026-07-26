From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] markdownlint-cli2: modernize
Date: Sun, 26 Jul 2026 22:35:44 +0000
Message-ID: <546104.patch.7c57a24f23a5@nixpkgs.nixlore.dev>
In-Reply-To: <546104@nixpkgs.nixlore.dev>
References: <546104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546104/commits/7c57a24f23a5b2d959bf962e9fb09e9ca77ccb17
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/ma/markdownlint-cli2/package.nix | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ma/markdownlint-cli2/package.nix b/pkgs/by-name/ma/markdownlint-cli2/package.nix
index 1ef558ac8663..a43ffb628f16 100644
--- a/pkgs/by-name/ma/markdownlint-cli2/package.nix
+++ b/pkgs/by-name/ma/markdownlint-cli2/package.nix
@@ -2,19 +2,18 @@
   lib,
   buildNpmPackage,
   fetchFromGitHub,
-  markdownlint-cli2,
   nix-update-script,
   runCommand,
 }:
 
-buildNpmPackage rec {
+buildNpmPackage (finalAttrs: {
   pname = "markdownlint-cli2";
   version = "0.23.1";
 
   src = fetchFromGitHub {
     owner = "DavidAnson";
     repo = "markdownlint-cli2";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-PV7C9GWEMNBrXuSk85NwJQPJq5uT5tEYgDPUN1Y2L1o=";
   };
 
@@ -29,8 +28,8 @@ buildNpmPackage rec {
 
   passthru = {
     tests = {
-      smoke = runCommand "${pname}-test" { nativeBuildInputs = [ markdownlint-cli2 ]; } ''
-        markdownlint-cli2 ${markdownlint-cli2}/lib/node_modules/markdownlint-cli2/CHANGELOG.md > $out
+      smoke = runCommand "markdownlint-cli2-test" { nativeBuildInputs = [ finalAttrs.finalPackage ]; } ''
+        markdownlint-cli2 ${finalAttrs.finalPackage}/lib/node_modules/markdownlint-cli2/CHANGELOG.md > $out
       '';
     };
     updateScript = nix-update-script {
@@ -39,7 +38,7 @@ buildNpmPackage rec {
   };
 
   meta = {
-    changelog = "https://github.com/DavidAnson/markdownlint-cli2/blob/v${version}/CHANGELOG.md";
+    changelog = "https://github.com/DavidAnson/markdownlint-cli2/blob/v${finalAttrs.version}/CHANGELOG.md";
     description = "Fast, flexible, configuration-based command-line interface for linting Markdown/CommonMark files with the markdownlint library";
     homepage = "https://github.com/DavidAnson/markdownlint-cli2";
     license = lib.licenses.mit;
@@ -49,4 +48,4 @@ buildNpmPackage rec {
     ];
     mainProgram = "markdownlint-cli2";
   };
-}
+})
