From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.rapidfuzz: 3.13.0 -> 3.14.0
Date: Wed, 27 Aug 2025 15:51:36 +0000
Message-ID: <437560.patch.1ba47caaa6e4@nixpkgs.nixlore.dev>
In-Reply-To: <437560@nixpkgs.nixlore.dev>
References: <437560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437560/commits/1ba47caaa6e49c258a2afb32f0ccf0230eb9d652
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/maxbachmann/RapidFuzz/compare/v3.13.0...v3.14.0

Changelog: https://github.com/maxbachmann/RapidFuzz/blob/v3.14.0/CHANGELOG.rst
---
 .../python-modules/rapidfuzz/default.nix      | 24 ++-----------------
 1 file changed, 2 insertions(+), 22 deletions(-)

diff --git a/pkgs/development/python-modules/rapidfuzz/default.nix b/pkgs/development/python-modules/rapidfuzz/default.nix
index 9803f449dc97..c02cc8d93ac2 100644
--- a/pkgs/development/python-modules/rapidfuzz/default.nix
+++ b/pkgs/development/python-modules/rapidfuzz/default.nix
@@ -3,7 +3,6 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitHub,
-  fetchpatch,
   cmake,
   cython,
   ninja,
@@ -18,30 +17,16 @@
 
 buildPythonPackage rec {
   pname = "rapidfuzz";
-  version = "3.13.0";
+  version = "3.14.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "maxbachmann";
     repo = "RapidFuzz";
     tag = "v${version}";
-    hash = "sha256-vwAqlTq4HIbmCL1HsHcgfVWETImxdqTsnenmX2RGXw8=";
+    hash = "sha256-KPVv4WU6MC17QDvcdpV86FH+FUcS8RMHxzmN/Gx2Cx8=";
   };
 
-  patches = [
-    # https://github.com/rapidfuzz/RapidFuzz/pull/446
-    (fetchpatch {
-      name = "support-taskflow-3.10.0.patch";
-      url = "https://github.com/rapidfuzz/RapidFuzz/commit/bba3281cc61ecc4ab4affe5d2d50389a4f6d7556.patch";
-      hash = "sha256-kAS6xsPY7eUTfKO+EAOW8bktY4cApvLEpRMciJEsPgk=";
-    })
-  ];
-
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail "Cython >=3.0.12, <3.1.0" Cython
-  '';
-
   build-system = [
     cmake
     cython
@@ -76,11 +61,6 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
-  disabledTests = lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) [
-    # segfaults
-    "test_cdist"
-  ];
-
   pythonImportsCheck = [
     "rapidfuzz.distance"
     "rapidfuzz.fuzz"
