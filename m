From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.aiohttp: 3.13.0 -> 3.13.1
Date: Mon, 20 Oct 2025 01:45:25 +0000
Message-ID: <453680.patch.6faaad0df64a@nixpkgs.nixlore.dev>
In-Reply-To: <453680@nixpkgs.nixlore.dev>
References: <453680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453680/commits/6faaad0df64a89bdbc81f3fd773b6a23ea5575ab
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/aio-libs/aiohttp/compare/v3.13.0...v3.13.1

Changelog: https://docs.aiohttp.org/en/v3.13.1/changes.html
---
 pkgs/development/python-modules/aiohttp/default.nix | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/aiohttp/default.nix b/pkgs/development/python-modules/aiohttp/default.nix
index 010a997cd972..d9897a535929 100644
--- a/pkgs/development/python-modules/aiohttp/default.nix
+++ b/pkgs/development/python-modules/aiohttp/default.nix
@@ -21,11 +21,11 @@
   aiosignal,
   async-timeout,
   attrs,
+  backports-zstd,
   frozenlist,
   multidict,
   propcache,
   yarl,
-  zstandard,
 
   # optional dependencies
   aiodns,
@@ -51,14 +51,14 @@
 
 buildPythonPackage rec {
   pname = "aiohttp";
-  version = "3.13.0";
+  version = "3.13.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "aio-libs";
     repo = "aiohttp";
     tag = "v${version}";
-    hash = "sha256-X4igOjBeAGDfUGwZAsjUWOWt3EFt53QSuUcdJ/5vBVU=";
+    hash = "sha256-gjFNGHfbajktxApj1RfUdMB4FuD8cFc6ueHZsRbV/uU=";
   };
 
   patches = lib.optionals (!lib.meta.availableOn stdenv.hostPlatform isa-l) [
@@ -105,13 +105,10 @@ buildPythonPackage rec {
   ]
   ++ optional-dependencies.speedups;
 
-
   optional-dependencies.speedups = [
     aiodns
+    backports-zstd
     (if isPyPy then brotlicffi else brotli)
-  ]
-  ++ lib.optionals (pythonOlder "3.14") [
-    zstandard
   ];
 
   nativeCheckInputs = [
