From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] cypress: 16.2.0 -> 16.2.1
Date: Fri, 11 Sep 2026 11:31:29 +0000
Message-ID: <562252.patch.974108f2bff9@nixpkgs.nixlore.dev>
In-Reply-To: <562252@nixpkgs.nixlore.dev>
References: <562252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562252/commits/974108f2bff955ae35dd213b5f6ffecd7217f22d
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/cy/cypress/package.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/cy/cypress/package.nix b/pkgs/by-name/cy/cypress/package.nix
index 372f94371d5f..a6f7d4f3d249 100644
--- a/pkgs/by-name/cy/cypress/package.nix
+++ b/pkgs/by-name/cy/cypress/package.nix
@@ -19,15 +19,15 @@ let
   availableBinaries = {
     x86_64-linux = {
       platform = "linux-x64";
-      hash = "sha256-Dngj14heqL5h9RVIW7L1Js6FVWCSqt25RTDoB7MPhs0=";
+      hash = "sha256-mS6tiWbkbp5IiQ6zYbMzhZGmefMsnVC2maGaakgxys4=";
     };
     aarch64-linux = {
       platform = "linux-arm64";
-      hash = "sha256-MYcp9VpiFDYvb86aGjPmAvij+Vtu8epBvJk4U6Z+tnM=";
+      hash = "sha256-m6kgLcQE8drGGv+2ZgkytnEPyVfBbEJShGOz4cDGZPw=";
     };
     aarch64-darwin = {
       platform = "darwin-arm64";
-      hash = "sha256-CjfdDau1dN27MuBzshFMThIfEMqgRIYrQ8BaLFnidKc=";
+      hash = "sha256-r8akzSxrjRrwE/Y5Y3rHgG4yr4FPRSX9eM5J7mriR6k=";
     };
   };
   inherit (stdenv.hostPlatform) system;
@@ -37,7 +37,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "cypress";
-  version = "16.2.0";
+  version = "16.2.1";
 
   src = fetchzip {
     url = "https://cdn.cypress.io/desktop/${finalAttrs.version}/${platform}/cypress.zip";
@@ -128,5 +128,8 @@ stdenv.mkDerivation (finalAttrs: {
       Crafter
       jonhermansen
     ];
+    knownVulnerabilities = [
+      "Uses Electron 41.7.0, EOL on August 24, 2026."
+    ];
   };
 })
