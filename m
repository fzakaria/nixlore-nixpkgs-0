From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/29] python3Packages.axis: 72 -> 74
Date: Fri, 10 Jul 2026 21:42:51 +0000
Message-ID: <540519.patch.10efb6d8e99e@nixpkgs.nixlore.dev>
In-Reply-To: <540519@nixpkgs.nixlore.dev>
References: <540519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540519/commits/10efb6d8e99e85f20115020a5ef16d14460e86d1
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Kane610/axis/compare/v72...v74

Changelog: https://github.com/Kane610/axis/releases/tag/v74
---
 pkgs/development/python-modules/axis/default.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/axis/default.nix b/pkgs/development/python-modules/axis/default.nix
index ec8c4321c657..a5ccc6d91180 100644
--- a/pkgs/development/python-modules/axis/default.nix
+++ b/pkgs/development/python-modules/axis/default.nix
@@ -4,18 +4,19 @@
   buildPythonPackage,
   faust-cchardet,
   fetchFromGitHub,
-  httpx,
   orjson,
   packaging,
   pythonOlder,
   setuptools,
-  typing-extensions,
+  tomli,
+  tomli-w,
   xmltodict,
+  zeroconf,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "axis";
-  version = "72";
+  version = "74";
   pyproject = true;
 
   disabled = pythonOlder "3.14";
@@ -24,7 +25,7 @@ buildPythonPackage (finalAttrs: {
     owner = "Kane610";
     repo = "axis";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-xNqV3j7fQ+FmOZavVdV907m1ndAhk5HWIV5xE/a8hFI=";
+    hash = "sha256-fWhQe4NklAva4znXUwYhrMdC/VCu4oZgwsyGuGd9csk=";
   };
 
   postPatch = ''
@@ -38,11 +39,12 @@ buildPythonPackage (finalAttrs: {
   dependencies = [
     aiohttp
     faust-cchardet
-    httpx
     orjson
     packaging
-    typing-extensions
+    tomli
+    tomli-w
     xmltodict
+    zeroconf
   ];
 
   # Tests requires a server on localhost
