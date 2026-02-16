From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] extism-js: 1.5.1 -> 1.6.0
Date: Mon, 16 Feb 2026 02:38:08 +0000
Message-ID: <490916.patch.af4533798a58@nixpkgs.nixlore.dev>
In-Reply-To: <490916@nixpkgs.nixlore.dev>
References: <490916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490916/commits/af4533798a588ae634005268cb9d8b018f752652
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/extism/js-pdk/compare/v1.5.1...v1.6.0

Changelog: https://github.com/extism/js-pdk/releases/tag/v1.6.0
---
 pkgs/by-name/ex/extism-js/package.nix | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ex/extism-js/package.nix b/pkgs/by-name/ex/extism-js/package.nix
index 6c7d2e8d217c..4c8d0f5f24b4 100644
--- a/pkgs/by-name/ex/extism-js/package.nix
+++ b/pkgs/by-name/ex/extism-js/package.nix
@@ -12,14 +12,14 @@
 }:
 
 let
-  version = "1.5.1";
+  version = "1.6.0";
   tag = "v${version}";
   system = lib.replaceStrings [ "darwin" ] [ "macos" ] stdenvNoCC.hostPlatform.system;
   hashes = {
-    aarch64-darwin = "sha256-BHld8Dwwd6fexc05oHOIawa5PtGZAI61wQGWE8T+iMs=";
-    aarch64-linux = "sha256-KM3/y31OdLmEAcc48TSLmXei2GD6FhOHYlD7W/ErP+I=";
-    x86_64-darwin = "sha256-cE0JJK92pTJyGnHEZ7wA6+dpMvVOTMzFM2Mkwfy5kbQ=";
-    x86_64-linux = "sha256-9qSjqPFmUaUnpGQ/ldIpyFSgTWbUYozcckpYxpm5PJU=";
+    aarch64-darwin = "sha256-VI4lvaOXGgfDLXiiSRNc+Mt7Pu3hAeh44G5T4BrC4M4=";
+    aarch64-linux = "sha256-FaGGJQ5o1r/07IOf/yddRakOODppIJ3MEjnrnjrubhs=";
+    x86_64-darwin = "sha256-2FqHXCoHHwwp/lcnZMUsOkmfFXq3+e+siTmkNkOQ4ps=";
+    x86_64-linux = "sha256-Te0nHM9GUDHM0Nw156FA4TTX8wchZxzEqOH/gF1KrWg=";
   };
 in
 stdenvNoCC.mkDerivation {
@@ -61,6 +61,11 @@ stdenvNoCC.mkDerivation {
     versionCheckHook
   ];
 
+  # https://github.com/extism/js-pdk/pull/154
+  preInstallCheck = ''
+    version=1.5.1
+  '';
+
   meta = {
     changelog = "https://github.com/extism/js-pdk/releases/tag/${tag}";
     description = "Write Extism plugins in JavaScript & TypeScript";
