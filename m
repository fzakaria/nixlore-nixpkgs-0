From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.denonavr: modernize
Date: Wed, 04 Feb 2026 08:17:28 +0000
Message-ID: <486852.patch.5b814bf42e39@nixpkgs.nixlore.dev>
In-Reply-To: <486852@nixpkgs.nixlore.dev>
References: <486852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486852/commits/5b814bf42e39cd0fa1e37b0e8e051c7ab3f6984a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/denonavr/default.nix | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/denonavr/default.nix b/pkgs/development/python-modules/denonavr/default.nix
index f854498f2bdd..0390dd429a3c 100644
--- a/pkgs/development/python-modules/denonavr/default.nix
+++ b/pkgs/development/python-modules/denonavr/default.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  async-timeout,
   asyncstdlib,
   attrs,
   buildPythonPackage,
@@ -13,11 +12,10 @@
   pytest-httpx,
   pytest-timeout,
   pytestCheckHook,
-  pythonOlder,
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "denonavr";
   version = "1.3.1";
   pyproject = true;
@@ -25,7 +23,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "ol-iver";
     repo = "denonavr";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-GrcTNnGanyYwcRIqzh5gToe2Z0E5KM2V7Ph/eBFoljA=";
   };
 
@@ -38,8 +36,7 @@ buildPythonPackage rec {
     ftfy
     httpx
     netifaces
-  ]
-  ++ lib.optionals (pythonOlder "3.11") [ async-timeout ];
+  ];
 
   nativeCheckInputs = [
     pytest-asyncio
@@ -53,8 +50,8 @@ buildPythonPackage rec {
   meta = {
     description = "Automation Library for Denon AVR receivers";
     homepage = "https://github.com/ol-iver/denonavr";
-    changelog = "https://github.com/ol-iver/denonavr/releases/tag/${src.tag}";
+    changelog = "https://github.com/ol-iver/denonavr/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = [ ];
   };
-}
+})
