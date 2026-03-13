From: "Silvan Mosberger" <git@infinisil.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ci/eval/compare: Fix tests
Date: Fri, 13 Mar 2026 23:18:03 +0000
Message-ID: <499704.patch.3e93ae351ec4@nixpkgs.nixlore.dev>
In-Reply-To: <499704@nixpkgs.nixlore.dev>
References: <499704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499704/commits/3e93ae351ec458f3263f5c5e0d80e0c38c22ee3b
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/commit/ca6ce52e6a2991753c2d63c2e96d3cf0c91fd07f
didn't update the tests accordingly
---
 ci/eval/compare/test.nix | 12 +-----------
 1 file changed, 1 insertion(+), 11 deletions(-)

diff --git a/ci/eval/compare/test.nix b/ci/eval/compare/test.nix
index 323d71d87680..409f58296530 100644
--- a/ci/eval/compare/test.nix
+++ b/ci/eval/compare/test.nix
@@ -6,7 +6,7 @@
   lib ? pkgs.lib,
 }:
 let
-  fun = import ./maintainers.nix;
+  fun = import ./maintainers.nix { inherit lib; };
 
   mockPkgs =
     {
@@ -46,7 +46,6 @@ let
     testEmpty = {
       expr = fun {
         pkgs = mockPkgs { };
-        inherit lib;
         changedFiles = [ ];
         affectedAttrPaths = [ ];
       };
@@ -59,7 +58,6 @@ let
     testNonExistentAffected = {
       expr = fun {
         pkgs = mockPkgs { };
-        inherit lib;
         changedFiles = [ "a" ];
         affectedAttrPaths = [ [ "b" ] ];
       };
@@ -74,7 +72,6 @@ let
         pkgs = mockPkgs {
           packages = [ [ "b" ] ];
         };
-        inherit lib;
         changedFiles = [ "a" ];
         affectedAttrPaths = [ [ "b" ] ];
       };
@@ -89,7 +86,6 @@ let
         pkgs = mockPkgs {
           packages = [ [ "b" ] ];
         };
-        inherit lib;
         # Also tests that subpaths work
         changedFiles = [ "b/c" ];
         affectedAttrPaths = [ [ "b" ] ];
@@ -110,7 +106,6 @@ let
           packages = [ [ "b" ] ];
           githubTeams = false;
         };
-        inherit lib;
         changedFiles = [ "b/c" ];
         affectedAttrPaths = [ [ "b" ] ];
       };
@@ -130,7 +125,6 @@ let
         pkgs = mockPkgs {
           packages = [ [ "hello" ] ];
         };
-        inherit lib;
         changedFiles = [ "pkgs/by-name/he/hello/sources.json" ];
         affectedAttrPaths = [ ];
       };
@@ -149,7 +143,6 @@ let
         pkgs = mockPkgs {
           packages = [ [ "hello" ] ];
         };
-        inherit lib;
         changedFiles = [ "pkgs/by-name/README.md" ];
         affectedAttrPaths = [ ];
       };
@@ -164,7 +157,6 @@ let
         pkgs = mockPkgs {
           packages = [ [ "hello" ] ];
         };
-        inherit lib;
         changedFiles = [
           "hello"
           "pkgs/by-name/he/hello/sources.json"
@@ -186,7 +178,6 @@ let
         pkgs = mockPkgs {
           modules = [ "a" ];
         };
-        inherit lib;
         changedFiles = [ "a" ];
         affectedAttrPaths = [ ];
       };
@@ -206,7 +197,6 @@ let
           modules = [ "a" ];
           githubTeams = false;
         };
-        inherit lib;
         changedFiles = [ "a" ];
         affectedAttrPaths = [ ];
       };
