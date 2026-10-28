From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.aiohttp-sse: 2.2.0 -> 3.0
Date: Wed, 28 Oct 2026 04:49:40 +0000
Message-ID: <579924.patch.9e282946c771@nixpkgs.nixlore.dev>
In-Reply-To: <579924@nixpkgs.nixlore.dev>
References: <579924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579924/commits/9e282946c771aab2c2da7efa663f1258ba58157e
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/aio-libs/aiohttp-sse/compare/v2.2.0...v3.0

Changelog: https://github.com/aio-libs/aiohttp-sse/blob/v3.0/CHANGES.rst
---
 .../python-modules/aiohttp-sse/default.nix     | 18 ++----------------
 1 file changed, 2 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/python-modules/aiohttp-sse/default.nix b/pkgs/development/python-modules/aiohttp-sse/default.nix
index 95985be62618..fa397f2ac443 100644
--- a/pkgs/development/python-modules/aiohttp-sse/default.nix
+++ b/pkgs/development/python-modules/aiohttp-sse/default.nix
@@ -2,7 +2,6 @@
   aiohttp,
   buildPythonPackage,
   fetchFromGitHub,
-  fetchpatch,
   lib,
   pytest-aiohttp,
   pytest-cov-stub,
@@ -12,29 +11,16 @@
 
 buildPythonPackage rec {
   pname = "aiohttp-sse";
-  version = "2.2.0";
+  version = "3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "aio-libs";
     repo = "aiohttp-sse";
     tag = "v${version}";
-    hash = "sha256-iCjWuECUQukCtlQPjztEwawqSzd3LvvWRGXnhZem22w=";
+    hash = "sha256-5Q5k2R0kE1U8IvT9sidezpUYKSjRwSzzMJA4EDMIWfo=";
   };
 
-  patches = [
-    (fetchpatch {
-      name = "pytest-asyncio-compat.patch";
-      url = "https://github.com/aio-libs/aiohttp-sse/commit/22c8041f5f737f76bdba2f2fded58abacf04c913.patch";
-      hash = "sha256-CZjXgDKbm3XmS0tn3MGZMnZ84ZLt4o6v9boAYXYa6A4=";
-    })
-    # Fix build with python 3.14
-    (fetchpatch {
-      url = "https://github.com/aio-libs/aiohttp-sse/commit/9eec5f5b0355bb3853d0e4f2af6486c9a5887e38.patch";
-      hash = "sha256-KDMhKxomfrHOOUHSkaZCr3+FUod+N2YRR+33VsrjtYM=";
-    })
-  ];
-
   build-system = [ setuptools ];
 
   dependencies = [
