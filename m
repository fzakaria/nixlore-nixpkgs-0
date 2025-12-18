From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.numcodecs: 0.16.1 -> 0.16.3
Date: Thu, 18 Dec 2025 21:21:16 +0000
Message-ID: <472181.patch.b2883f8d62e8@nixpkgs.nixlore.dev>
In-Reply-To: <472181@nixpkgs.nixlore.dev>
References: <472181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472181/commits/b2883f8d62e816c58c4be0c2c71ec73ff9d3142a
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes: https://numcodecs.readthedocs.io/en/latest/release.html#version-0-16-3

This update fixes compilation with GCC 15 (C23 standard) by updating the bundled c-blosc.
It also adds pyzstd and the zstd CLI tool as check dependencies to enable and pass tests.
---
 pkgs/development/python-modules/numcodecs/default.nix | 8 ++++++--
 pkgs/top-level/python-packages.nix                    | 4 +++-
 2 files changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/numcodecs/default.nix b/pkgs/development/python-modules/numcodecs/default.nix
index 70f5a96196be..3f41e2b621b2 100644
--- a/pkgs/development/python-modules/numcodecs/default.nix
+++ b/pkgs/development/python-modules/numcodecs/default.nix
@@ -17,23 +17,25 @@
 
   # optional-dependencies
   crc32c,
+  pyzstd,
 
   # tests
   msgpack,
   pytestCheckHook,
   importlib-metadata,
+  zstd,
 }:
 
 buildPythonPackage rec {
   pname = "numcodecs";
-  version = "0.16.1";
+  version = "0.16.3";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-xH8g1lZFRWjGtGl84CCB5ru1EvGYc4xqVvr+gCnJf7E=";
+    hash = "sha256-U9cFhl+q8KeSfJc683d1MgAcj7tlPeEZwehEYIYU15k=";
   };
 
   build-system = [
@@ -51,6 +53,7 @@ buildPythonPackage rec {
   optional-dependencies = {
     crc32c = [ crc32c ];
     msgpack = [ msgpack ];
+    pyzstd = [ pyzstd ];
     # zfpy = [ zfpy ];
   };
 
@@ -61,6 +64,7 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     pytestCheckHook
     importlib-metadata
+    zstd
   ]
   ++ lib.concatAttrValues optional-dependencies;
 
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d5b47cbd5970..5ca76776fcea 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10974,7 +10974,9 @@ self: super: with self; {
 
   numbagg = callPackage ../development/python-modules/numbagg { };
 
-  numcodecs = callPackage ../development/python-modules/numcodecs { };
+  numcodecs = callPackage ../development/python-modules/numcodecs {
+    inherit (pkgs) zstd;
+  };
 
   numdifftools = callPackage ../development/python-modules/numdifftools { };
 
