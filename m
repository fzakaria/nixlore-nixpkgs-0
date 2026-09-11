From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] cypress: 15.19.0 -> 16.1.0
Date: Fri, 11 Sep 2026 11:31:27 +0000
Message-ID: <562252.patch.00e9b7f1c78e@nixpkgs.nixlore.dev>
In-Reply-To: <562252@nixpkgs.nixlore.dev>
References: <562252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562252/commits/00e9b7f1c78ec49ad7721b492592206736d1e7af
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://docs.cypress.io/app/references/changelog#16-1-0
Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/cy/cypress/package.nix | 18 ++++++++----------
 1 file changed, 8 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/cy/cypress/package.nix b/pkgs/by-name/cy/cypress/package.nix
index 48de7545df25..592853f5d5af 100644
--- a/pkgs/by-name/cy/cypress/package.nix
+++ b/pkgs/by-name/cy/cypress/package.nix
@@ -19,15 +19,15 @@ let
   availableBinaries = {
     x86_64-linux = {
       platform = "linux-x64";
-      hash = "sha256-RkuHmZWKQOQKERQ/b86oIYF8QAd90tanzkREtKoj7eM=";
+      hash = "sha256-dChV9fpt5LGvc/C///EhfZtX5fi5XI/6tLlZ2bBpFdw=";
     };
     aarch64-linux = {
       platform = "linux-arm64";
-      hash = "sha256-me1xSE0Laa+3cfQ5Vx17pZZ8z3BtUU9SnOYWcuA26R4=";
+      hash = "sha256-X8IZMCP/15mEEkCeOoxd/bGOVTQQniS5WjM28CwsES4=";
     };
     aarch64-darwin = {
       platform = "darwin-arm64";
-      hash = "sha256-3ZPSwjLFUG8QaIsj7XgvwrA4TTXm3StGdSTd3qg0TJ4=";
+      hash = "sha256-hi3Za1TflGJbT5bDTka66qROKSalq1FpLm2KHbxeXLc=";
     };
   };
   inherit (stdenv.hostPlatform) system;
@@ -35,12 +35,12 @@ let
     availableBinaries.${system} or (throw "cypress: No binaries available for system ${system}");
   inherit (binary) platform hash;
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "cypress";
-  version = "15.19.0";
+  version = "16.1.0";
 
   src = fetchzip {
-    url = "https://cdn.cypress.io/desktop/${version}/${platform}/cypress.zip";
+    url = "https://cdn.cypress.io/desktop/${finalAttrs.version}/${platform}/cypress.zip";
     inherit hash;
     stripRoot = !stdenv.hostPlatform.isDarwin;
   };
@@ -115,6 +115,7 @@ stdenv.mkDerivation rec {
   };
 
   meta = {
+    changelog = "https://docs.cypress.io/app/references/changelog";
     description = "Fast, easy and reliable testing for anything that runs in a browser";
     homepage = "https://www.cypress.io";
     mainProgram = "Cypress";
@@ -127,8 +128,5 @@ stdenv.mkDerivation rec {
       Crafter
       jonhermansen
     ];
-    knownVulnerabilities = [
-      "Uses Electron 37.6.0, EOL on October 4, 2025, Several CVEs known."
-    ];
   };
-}
+})
