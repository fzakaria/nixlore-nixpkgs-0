From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.gitpython: don't propagate gitMinimal
Date: Tue, 04 Aug 2026 20:22:02 +0000
Message-ID: <549279.patch.7f5d8d18887d@nixpkgs.nixlore.dev>
In-Reply-To: <549279@nixpkgs.nixlore.dev>
References: <549279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549279/commits/7f5d8d18887dfa9ba27528b27a58a4fd79524e59
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gitpython/default.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/gitpython/default.nix b/pkgs/development/python-modules/gitpython/default.nix
index a2a183f6e448..34d4a662d6a4 100644
--- a/pkgs/development/python-modules/gitpython/default.nix
+++ b/pkgs/development/python-modules/gitpython/default.nix
@@ -1,10 +1,9 @@
 {
   lib,
   buildPythonPackage,
-  ddt,
   fetchFromGitHub,
   gitdb,
-  pkgs,
+  gitMinimal,
   setuptools,
 }:
 
@@ -22,15 +21,13 @@ buildPythonPackage (finalAttrs: {
 
   postPatch = ''
     substituteInPlace git/cmd.py \
-      --replace 'git_exec_name = "git"' 'git_exec_name = "${pkgs.gitMinimal}/bin/git"'
+      --replace-fail 'git_exec_name = "git"' 'git_exec_name = "${lib.getExe gitMinimal}"'
   '';
 
   build-system = [ setuptools ];
 
   dependencies = [
-    ddt
     gitdb
-    pkgs.gitMinimal
   ];
 
   # Tests require a git repo
