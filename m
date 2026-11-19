From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bitwarden-desktop: 2026.10.4 -> 2026.11.0
Date: Thu, 19 Nov 2026 21:05:11 +0000
Message-ID: <590600.patch.3456422c8d47@nixpkgs.nixlore.dev>
In-Reply-To: <590600@nixpkgs.nixlore.dev>
References: <590600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590600/commits/3456422c8d479b10ced9ffd388120bbe58a0b262
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/bitwarden/clients/compare/desktop-v2026.10.4...desktop-v2026.11.0

Changelog: https://github.com/bitwarden/clients/releases/tag/desktop-v2026.11.0
---
 pkgs/by-name/bi/bitwarden-desktop/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/bi/bitwarden-desktop/package.nix b/pkgs/by-name/bi/bitwarden-desktop/package.nix
index 9d7fdba49083..e054208f1b99 100644
--- a/pkgs/by-name/bi/bitwarden-desktop/package.nix
+++ b/pkgs/by-name/bi/bitwarden-desktop/package.nix
@@ -27,13 +27,13 @@ let
 in
 buildNpmPackage (finalAttrs: {
   pname = "bitwarden-desktop";
-  version = "2026.10.4";
+  version = "2026.11.0";
 
   src = fetchFromGitHub {
     owner = "bitwarden";
     repo = "clients";
     tag = "desktop-v${finalAttrs.version}";
-    hash = "sha256-SwUuUNhn1bOg9+xAA3UTxci+jcvGJdVsNwZI1doft4M=";
+    hash = "sha256-l/YdVJveeQC0dNCCzeM5ns19QKyOcSohUgA2RNP/VMU=";
   };
 
   patches = [
@@ -74,7 +74,7 @@ buildNpmPackage (finalAttrs: {
 
   npmWorkspace = "apps/desktop";
   npmDepsFetcherVersion = 2;
-  npmDepsHash = "sha256-PRa68CQEg734mHoqU42KMlopEQaADsd9LRwEaTzfQLY=";
+  npmDepsHash = "sha256-I+8QA5r2cDhmGg8YxNmVurhyVU8vCwU4qXTDg4VelRQ=";
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs)
@@ -84,7 +84,7 @@ buildNpmPackage (finalAttrs: {
       cargoRoot
       patches
       ;
-    hash = "sha256-q7fDejVEE5Q0rzGP6ATeljatuC9GWqX3yCx+As1TjmA=";
+    hash = "sha256-fUMCzkAUCiCdH0FdiyEQZIvcHJUGPv1YASwLOHEwN4E=";
   };
   cargoRoot = "apps/desktop/desktop_native";
 
@@ -158,7 +158,7 @@ buildNpmPackage (finalAttrs: {
 
   checkFlags = [
     # fails in zbus
-    "--skip=password::password::tests::test"
+    "--skip=password::os::tests::test"
     # requires some debug feature to be enabled
     "--skip=storage::serialization::tests::test_keydata_from_corrupted_bytes"
     "--skip=storage::serialization::tests::test_keydata_from_empty_bytes"
