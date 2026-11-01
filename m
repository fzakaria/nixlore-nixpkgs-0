From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.anyio: 4.15.1 -> 4.16.0
Date: Sun, 01 Nov 2026 12:56:27 +0000
Message-ID: <581740.patch.95ad71869811@nixpkgs.nixlore.dev>
In-Reply-To: <581740@nixpkgs.nixlore.dev>
References: <581740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581740/commits/95ad718698111a9efdc6c8da5e2a9c14c95e779c
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/agronholm/anyio/blob/4.16.0/docs/versionhistory.rst
---
 pkgs/development/python-modules/anyio/default.nix | 15 ++-------------
 1 file changed, 2 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/anyio/default.nix b/pkgs/development/python-modules/anyio/default.nix
index c7b180dfa819..19e4054cbaed 100644
--- a/pkgs/development/python-modules/anyio/default.nix
+++ b/pkgs/development/python-modules/anyio/default.nix
@@ -3,7 +3,6 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  fetchpatch,
 
   # build-system
   setuptools-scm,
@@ -32,23 +31,16 @@
 
 buildPythonPackage rec {
   pname = "anyio";
-  version = "4.15.1";
+  version = "4.16.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "agronholm";
     repo = "anyio";
     tag = version;
-    hash = "sha256-cuTOVLyqLfp4LMuBd1BnFgey2gu3wehDk7VAb7yoqng=";
+    hash = "sha256-55tOEitGe9Fl76LR4RdP/1ixWI/HsQ1LxB6pY16uZvg=";
   };
 
-  patches = [
-    (fetchpatch {
-      url = "https://github.com/agronholm/anyio/commit/818e4ac441fa27e9fac893496fc5a4fbe0a58689.patch";
-      hash = "sha256-BKREdk6kUQHxX8ab1dijdvNwBHNcCHK25cqal7lDbqA=";
-    })
-  ];
-
   build-system = [ setuptools-scm ];
 
   dependencies = [
@@ -75,9 +67,6 @@ buildPythonPackage rec {
 
   pytestFlags = [
     "-Wignore::trio.TrioDeprecationWarning"
-    # DeprecationWarning for asyncio.iscoroutinefunction is propagated from uvloop used internally
-    # https://github.com/agronholm/anyio/commit/e7bb0bd496b1ae0d1a81b86de72312d52e8135ed
-    "-Wignore::DeprecationWarning"
   ];
 
   disabledTestMarks = [
