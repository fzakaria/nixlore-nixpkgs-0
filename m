From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 007/100] python3Packages.aiohasupervisor: 0.5.0 -> 0.6.0
Date: Wed, 05 Aug 2026 17:37:13 +0000
Message-ID: <549606.patch.ddcd3fe126bf@nixpkgs.nixlore.dev>
In-Reply-To: <549606@nixpkgs.nixlore.dev>
References: <549606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549606/commits/ddcd3fe126bf96da915f4400697c472ce5bc3e98
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/home-assistant-libs/python-supervisor-client/releases/tag/0.6.0
---
 .../python-modules/aiohasupervisor/default.nix    | 15 +++++----------
 1 file changed, 5 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/aiohasupervisor/default.nix b/pkgs/development/python-modules/aiohasupervisor/default.nix
index c699d6128ffa..f6b5ada629a7 100644
--- a/pkgs/development/python-modules/aiohasupervisor/default.nix
+++ b/pkgs/development/python-modules/aiohasupervisor/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   aiohttp,
-  aioresponses,
+  aiointercept,
   buildPythonPackage,
   fetchFromGitHub,
   mashumaro,
@@ -17,19 +17,19 @@
 
 buildPythonPackage rec {
   pname = "aiohasupervisor";
-  version = "0.5.0";
+  version = "0.6.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "home-assistant-libs";
     repo = "python-supervisor-client";
     tag = version;
-    hash = "sha256-qIj3kiKSo0aUj7b250c39FqxU3jV6uegmBlxR6wOkQ8=";
+    hash = "sha256-OAuLee6hbShgEDN/3oD7O6KzxylnfrJoCgMPjluYcG8=";
   };
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail "setuptools>=68.0,<82.1" "setuptools"
+      --replace-fail "setuptools>=68.0,<83.1" "setuptools"
   '';
 
   nativeBuildInputs = [
@@ -46,18 +46,13 @@ buildPythonPackage rec {
   ];
 
   nativeCheckInputs = [
-    aioresponses
+    aiointercept
     pytest-aiohttp
     pytest-cov-stub
     pytest-timeout
     pytestCheckHook
   ];
 
-  disabledTests = [
-    # mocked url differs with empty query param value vs dropped query param
-    "test_download_backup"
-  ];
-
   pythonImportsCheck = [ "aiohasupervisor" ];
 
   meta = {
