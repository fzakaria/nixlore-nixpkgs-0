From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.scs: 3.2.7.post0 -> 3.2.8
Date: Wed, 13 Aug 2025 19:28:11 +0000
Message-ID: <433462.patch.3ddf2d43eb62@nixpkgs.nixlore.dev>
In-Reply-To: <433462@nixpkgs.nixlore.dev>
References: <433462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433462/commits/3ddf2d43eb626c83c10960622523e7f88f26ca43
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/bodono/scs-python/compare/3.2.7.post2...3.2.8

Changelog: https://github.com/bodono/scs-python/releases/tag/3.2.8
---
 pkgs/development/python-modules/scs/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/scs/default.nix b/pkgs/development/python-modules/scs/default.nix
index 5e53e2c793af..4668c0996151 100644
--- a/pkgs/development/python-modules/scs/default.nix
+++ b/pkgs/development/python-modules/scs/default.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  pkgs,
   buildPythonPackage,
   fetchFromGitHub,
 
@@ -21,15 +22,15 @@
 
 buildPythonPackage rec {
   pname = "scs";
-  version = "3.2.7.post2";
+  inherit (pkgs.scs) version;
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "bodono";
     repo = "scs-python";
     tag = version;
-    hash = "sha256-A626gK30J4e/TrJMXYc+jMgYw7fNcnWfnTeXlyYQNMM=";
     fetchSubmodules = true;
+    hash = "sha256-Dv0LDY6JFFq/dpcDsnU+ErnHJ8RDpaNhrRjEwY31Szk=";
   };
 
   postPatch = ''
@@ -63,7 +64,7 @@ buildPythonPackage rec {
       Can solve: linear programs (LPs), second-order cone programs (SOCPs), semidefinite programs (SDPs),
       exponential cone programs (ECPs), and power cone programs (PCPs), or problems with any combination of those cones.
     '';
-    homepage = "https://github.com/cvxgrp/scs"; # upstream C package
+    inherit (pkgs.scs.meta) homepage;
     downloadPage = "https://github.com/bodono/scs-python";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ drewrisinger ];
