From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pywaze: 1.2.1 -> 1.2.3
Date: Sun, 04 Oct 2026 15:44:03 +0000
Message-ID: <570199.patch.e5c644c7b6f2@nixpkgs.nixlore.dev>
In-Reply-To: <570199@nixpkgs.nixlore.dev>
References: <570199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570199/commits/e5c644c7b6f2ad6d655b902c2b1a08f8ea6a1a27
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/eifinger/pywaze/releases/tag/v1.2.3
---
 pkgs/development/python-modules/pywaze/default.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/pywaze/default.nix b/pkgs/development/python-modules/pywaze/default.nix
index 7d1f86517f4b..52983d090e1b 100644
--- a/pkgs/development/python-modules/pywaze/default.nix
+++ b/pkgs/development/python-modules/pywaze/default.nix
@@ -1,6 +1,7 @@
 {
   lib,
   buildPythonPackage,
+  curl-cffi,
   fetchFromGitHub,
   hatchling,
   httpx,
@@ -13,23 +14,24 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pywaze";
-  version = "1.2.1";
+  version = "1.2.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "eifinger";
     repo = "pywaze";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+WRz4j1iq5fb3w/uM/wJ2mZNpOxAYbylB5jQS0BVwrY=";
+    hash = "sha256-p/UU/gBc0Pc5yGwJssI706wf5ODV0Q2vW6X4vrP/Jq8=";
   };
 
-  nativeBuildInputs = [
-    pyprojectVersionPatchHook
-  ];
+  nativeBuildInputs = [ pyprojectVersionPatchHook ];
 
   build-system = [ hatchling ];
 
-  dependencies = [ httpx ];
+  dependencies = [
+    curl-cffi
+    httpx
+  ];
 
   nativeCheckInputs = [
     pytest-asyncio
