From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.caio: 0.9.22 -> 0.9.25
Date: Fri, 09 Jan 2026 00:02:08 +0000
Message-ID: <478233.patch.149da6f10be6@nixpkgs.nixlore.dev>
In-Reply-To: <478233@nixpkgs.nixlore.dev>
References: <478233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478233/commits/149da6f10be6edca10415b824f56de956ff70033
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Supports python 3.14

DIFF: https://github.com/mosquito/caio/compare/0.9.22...0.9.25
---
 pkgs/development/python-modules/caio/default.nix | 15 ++++++---------
 1 file changed, 6 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/caio/default.nix b/pkgs/development/python-modules/caio/default.nix
index 31226780006d..3ca296b82657 100644
--- a/pkgs/development/python-modules/caio/default.nix
+++ b/pkgs/development/python-modules/caio/default.nix
@@ -1,33 +1,30 @@
 {
   lib,
   stdenv,
-  aiomisc,
+  aiomisc-pytest,
   buildPythonPackage,
   fetchFromGitHub,
-  pytest-aiohttp,
-  pytest-asyncio_0,
-  pytest8_3CheckHook,
+  pytestCheckHook,
   setuptools,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "caio";
-  version = "0.9.22";
+  version = "0.9.25";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mosquito";
     repo = "caio";
     tag = finalAttrs.version;
-    hash = "sha256-O86SLZ+8bzPYtvLnmY5gLPYLWvNaktQwIEQckJR15LI=";
+    hash = "sha256-uKQJWGYtBdpcfFD6yDKjIz0H0FEq4dmCP50sbVGYRGU=";
   };
 
   build-system = [ setuptools ];
 
   nativeCheckInputs = [
-    aiomisc
-    (pytest-aiohttp.override { pytest-asyncio = pytest-asyncio_0; })
-    pytest8_3CheckHook
+    aiomisc-pytest
+    pytestCheckHook
   ];
 
   env.NIX_CFLAGS_COMPILE = toString (
