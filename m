From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.coreapi: fix build on Python 3.13
Date: Wed, 07 Jan 2026 12:24:11 +0000
Message-ID: <477722.patch.f8be84394035@nixpkgs.nixlore.dev>
In-Reply-To: <477722@nixpkgs.nixlore.dev>
References: <477722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477722/commits/f8be843940354ca5d15bc1ec24d2d6b66d6ab04b
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/coreapi/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/coreapi/default.nix b/pkgs/development/python-modules/coreapi/default.nix
index 6a0dd2026df4..fb4647409ac8 100644
--- a/pkgs/development/python-modules/coreapi/default.nix
+++ b/pkgs/development/python-modules/coreapi/default.nix
@@ -2,12 +2,12 @@
   lib,
   fetchFromGitHub,
   buildPythonPackage,
-  pythonAtLeast,
   django,
   coreschema,
   itypes,
   uritemplate,
   requests,
+  standard-cgi,
   pytest,
 }:
 
@@ -16,9 +16,6 @@ buildPythonPackage rec {
   version = "2.3.3";
   format = "setuptools";
 
-  # cgi module was removed in 3.13, upstream repo archived since 2019
-  disabled = pythonAtLeast "3.13";
-
   src = fetchFromGitHub {
     repo = "python-client";
     owner = "core-api";
@@ -32,6 +29,7 @@ buildPythonPackage rec {
     itypes
     uritemplate
     requests
+    standard-cgi
   ];
 
   nativeCheckInputs = [ pytest ];
