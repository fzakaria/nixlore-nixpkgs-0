From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.thriftpy2: 0.5.3 -> 0.7.0
Date: Mon, 10 Aug 2026 21:17:45 +0000
Message-ID: <551275.patch.316b9667084e@nixpkgs.nixlore.dev>
In-Reply-To: <551275@nixpkgs.nixlore.dev>
References: <551275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551275/commits/316b9667084efd3b3ca73e23f0c93e23cca8b54d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Thriftpy/thriftpy2/compare/v0.5.3...v0.7.0

Changelog: https://github.com/Thriftpy/thriftpy2/blob/v0.7.0/CHANGES.rst
---
 .../python-modules/thriftpy2/default.nix      | 21 +++++++------------
 1 file changed, 8 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/thriftpy2/default.nix b/pkgs/development/python-modules/thriftpy2/default.nix
index 9822419f92b3..b6e771173698 100644
--- a/pkgs/development/python-modules/thriftpy2/default.nix
+++ b/pkgs/development/python-modules/thriftpy2/default.nix
@@ -1,43 +1,38 @@
 {
   lib,
+  aiohttp,
   buildPythonPackage,
   cython,
   fetchFromGitHub,
-  fetchpatch,
+  ijson,
   ply,
-  six,
   setuptools,
-  tornado,
 }:
 
 buildPythonPackage rec {
   pname = "thriftpy2";
-  version = "0.5.3";
+  version = "0.7.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Thriftpy";
     repo = "thriftpy2";
     tag = "v${version}";
-    hash = "sha256-idUKqpyRj8lq9Aq6vEEeYEawzRPOdNsySnkgfhwPtMc=";
+    hash = "sha256-vbNCPYWO/D+7/UJU/0ATdLzZ4lIPOKeBZ1sgWCdxx/c=";
   };
 
-  patches = [
-    (fetchpatch {
-      url = "https://github.com/Thriftpy/thriftpy2/commit/0127d259eb4b96acb060cd158ca709f0597b148c.patch";
-      sha256 = "sha256-UBcbd8NTkPyko1s9jTjKlQ7HprwtyOZS0m66u1CPH3A=";
-    })
-  ];
   build-system = [ setuptools ];
 
   nativeBuildInputs = [ cython ];
 
   dependencies = [
     ply
-    six
-    tornado
+    ijson
   ];
 
+  optional-dependencies = {
+    aiohttp = [ aiohttp ];
+  };
   # Not all needed files seems to be present
   doCheck = false;
 
