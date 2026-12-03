From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 072/100] python3Packages.pyrainbird: 6.8.0 -> 6.10.0
Date: Thu, 03 Dec 2026 01:25:33 +0000
Message-ID: <596878.patch.cde02c5cd824@nixpkgs.nixlore.dev>
In-Reply-To: <596878@nixpkgs.nixlore.dev>
References: <596878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596878/commits/cde02c5cd82436d9925a9f5c86dc26d797c6fc4b
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/allenporter/pyrainbird/compare/6.8.0...6.10.0

Changelog: https://github.com/allenporter/pyrainbird/releases/tag/6.10.0
---
 pkgs/development/python-modules/pyrainbird/default.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/pyrainbird/default.nix b/pkgs/development/python-modules/pyrainbird/default.nix
index f9362f5d7f82..64dcad6234e2 100644
--- a/pkgs/development/python-modules/pyrainbird/default.nix
+++ b/pkgs/development/python-modules/pyrainbird/default.nix
@@ -3,6 +3,7 @@
   aiohttp,
   aiohttp-retry,
   buildPythonPackage,
+  cryptography,
   fetchFromGitHub,
   freezegun,
   ical,
@@ -23,22 +24,18 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyrainbird";
-  version = "6.8.0";
+  version = "6.10.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "allenporter";
     repo = "pyrainbird";
     tag = finalAttrs.version;
-    hash = "sha256-yJ1Sg3gTu/0ACBLd0sAYVfbMR8vNv1a5QzWiSGFoS6c=";
+    hash = "sha256-2hXe/26IUEAqIyoSc9NUFvaorHyVoqflWX6IUQgHmQM=";
   };
 
   build-system = [ setuptools ];
 
-  pythonRelaxDeps = [
-    "aiohttp"
-  ];
-
   dependencies = [
     aiohttp
     aiohttp-retry
@@ -52,6 +49,7 @@ buildPythonPackage (finalAttrs: {
   __darwinAllowLocalNetworking = true;
 
   nativeCheckInputs = [
+    cryptography
     freezegun
     parameterized
     pytest-aiohttp
