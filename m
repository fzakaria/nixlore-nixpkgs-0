From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.midea-local: 7.0.0 -> 10.1.0
Date: Sun, 30 Aug 2026 07:16:33 +0000
Message-ID: <557922.patch.5bda016e3c80@nixpkgs.nixlore.dev>
In-Reply-To: <557922@nixpkgs.nixlore.dev>
References: <557922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557922/commits/5bda016e3c80358132b24424ed69e7ecd8cf039f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/midea-lan/midea-local/compare/v7.0.0...v10.1.0

Changelog: https://github.com/midea-lan/midea-local/releases/tag/v10.1.0
---
 .../python-modules/midea-local/default.nix        | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/midea-local/default.nix b/pkgs/development/python-modules/midea-local/default.nix
index 013bdb506fb1..4aaa99ef2297 100644
--- a/pkgs/development/python-modules/midea-local/default.nix
+++ b/pkgs/development/python-modules/midea-local/default.nix
@@ -6,24 +6,24 @@
   aiofiles,
   aiohttp,
   colorlog,
-  commonregex,
   defusedxml,
-  deprecated,
   ifaddr,
   pycryptodome,
   platformdirs,
+  typing-extensions,
+  pytestCheckHook,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "midea-local";
-  version = "7.0.0";
+  version = "10.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "midea-lan";
     repo = "midea-local";
-    tag = "midea-local-v${finalAttrs.version}";
-    hash = "sha256-Z/zycW57/hmDIQVBWZmREtsMLaXSJTqDfuUUyf+tpUI=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-aCQsA9N6s4r2x466DNTUFqxRP4dfXZBSD9rrC9Bvrb4=";
   };
 
   build-system = [ setuptools ];
@@ -32,14 +32,15 @@ buildPythonPackage (finalAttrs: {
     aiofiles
     aiohttp
     colorlog
-    commonregex
     defusedxml
-    deprecated
     ifaddr
     pycryptodome
     platformdirs
+    typing-extensions
   ];
 
+  nativeCheckInputs = [ pytestCheckHook ];
+
   pythonImportsCheck = [ "midealocal" ];
 
   meta = {
