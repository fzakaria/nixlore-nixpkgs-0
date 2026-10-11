From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.aiohttp: 3.14.3 -> 3.14.5
Date: Sun, 11 Oct 2026 19:57:30 +0000
Message-ID: <572937.patch.c6d3418c766e@nixpkgs.nixlore.dev>
In-Reply-To: <572937@nixpkgs.nixlore.dev>
References: <572937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572937/commits/c6d3418c766e8c616768c516d772400b5f718de2
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/aio-libs/aiohttp/compare/v3.14.3...v3.14.5

Changelog: https://docs.aiohttp.org/en/v3.14.5/changes.html
---
 .../python-modules/aiohttp/default.nix           | 16 +++-------------
 1 file changed, 3 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/aiohttp/default.nix b/pkgs/development/python-modules/aiohttp/default.nix
index b0b73909706c..fae0e6988f08 100644
--- a/pkgs/development/python-modules/aiohttp/default.nix
+++ b/pkgs/development/python-modules/aiohttp/default.nix
@@ -3,7 +3,6 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitHub,
-  fetchpatch2,
   isPyPy,
   pythonOlder,
 
@@ -49,25 +48,16 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aiohttp";
-  version = "3.14.3";
+  version = "3.14.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "aio-libs";
     repo = "aiohttp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-n8LH34N9V2Smqc23q/49gqRbP0U1glJAYiyPEGFtEmM=";
+    hash = "sha256-gSxqab8AYJ6PsMP1PYWUxQ8TJ9KtEehoekLD8ziBt+g=";
   };
 
-  patches = [
-    # https://github.com/aio-libs/aiohttp/issues/13520
-    (fetchpatch2 {
-      name = "cython-3.3.0-compat.patch";
-      url = "https://github.com/aio-libs/aiohttp/commit/fdebfa2b81c7f85c6dccddcbf4ab45d311970b03.patch?full_index=1";
-      hash = "sha256-feKp/utDEuFUqTjQOtpRgNKD9xq/CtcgLfsKGO5P2EQ=";
-    })
-  ];
-
   postPatch = ''
     rm -r vendor
     patchShebangs tools
@@ -78,7 +68,7 @@ buildPythonPackage (finalAttrs: {
       --replace-fail "cythonize: .install-cython" "cythonize:"
 
     # don't depend on coverage for tests
-    substituteInPlace setup.cfg \
+    substituteInPlace pytest.ini \
       --replace-fail "ignore:Couldn't import C tracer:coverage.exceptions.CoverageWarning" ""
   '';
 
