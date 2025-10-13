From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.aiohttp: 3.12.15 -> 3.13.0
Date: Mon, 13 Oct 2025 00:11:18 +0000
Message-ID: <451507.patch.071162cccee6@nixpkgs.nixlore.dev>
In-Reply-To: <451507@nixpkgs.nixlore.dev>
References: <451507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451507/commits/071162cccee696bb75e8bbe93f94a603b70bda07
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/aio-libs/aiohttp/compare/v3.12.15...v3.13.0

Changelog: https://docs.aiohttp.org/en/v3.13.0/changes.html
---
 pkgs/development/python-modules/aiohttp/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiohttp/default.nix b/pkgs/development/python-modules/aiohttp/default.nix
index d7203d464870..7a7163164594 100644
--- a/pkgs/development/python-modules/aiohttp/default.nix
+++ b/pkgs/development/python-modules/aiohttp/default.nix
@@ -6,6 +6,7 @@
   replaceVars,
   isPy310,
   isPyPy,
+  pythonOlder,
 
   # build-system
   cython,
@@ -24,6 +25,7 @@
   multidict,
   propcache,
   yarl,
+  zstandard,
 
   # optional dependencies
   aiodns,
@@ -49,14 +51,14 @@
 
 buildPythonPackage rec {
   pname = "aiohttp";
-  version = "3.12.15";
+  version = "3.13.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "aio-libs";
     repo = "aiohttp";
     tag = "v${version}";
-    hash = "sha256-nVDGSbzjCdyJFCsHq8kJigNA4vGs4Pg1Vyyvw+gKg2w=";
+    hash = "sha256-X4igOjBeAGDfUGwZAsjUWOWt3EFt53QSuUcdJ/5vBVU=";
   };
 
   patches = lib.optionals (!lib.meta.availableOn stdenv.hostPlatform isa-l) [
@@ -104,6 +106,9 @@ buildPythonPackage rec {
   optional-dependencies.speedups = [
     aiodns
     (if isPyPy then brotlicffi else brotli)
+  ]
+  ++ lib.optionals (pythonOlder "3.14") [
+    zstandard
   ];
 
   nativeCheckInputs = [
