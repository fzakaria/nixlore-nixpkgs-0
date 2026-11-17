From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 013/100] python3Packages.msgspec: 0.21.1 -> 0.22.0
Date: Tue, 17 Nov 2026 09:42:12 +0000
Message-ID: <589427.patch.2de41c82cc3e@nixpkgs.nixlore.dev>
In-Reply-To: <589427@nixpkgs.nixlore.dev>
References: <589427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589427/commits/2de41c82cc3e6c18394bc26926c2cdc90eb4f481
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/jcrist/msgspec/releases/tag/0.22.0
---
 .../python-modules/msgspec/default.nix         | 18 ++----------------
 1 file changed, 2 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/python-modules/msgspec/default.nix b/pkgs/development/python-modules/msgspec/default.nix
index 5534f2484811..48c80b938ddf 100644
--- a/pkgs/development/python-modules/msgspec/default.nix
+++ b/pkgs/development/python-modules/msgspec/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  fetchpatch,
   attrs,
   coverage,
   furo,
@@ -24,7 +23,7 @@
 
 buildPythonPackage rec {
   pname = "msgspec";
-  version = "0.21.1";
+  version = "0.22.0";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -35,22 +34,9 @@ buildPythonPackage rec {
     # use `$Format:%d$` in msgspec/_version.py, and GitHub produces different
     # tarballs depending on whether tagged commit is the last commit, see
     # https://github.com/NixOS/nixpkgs/issues/84312
-    hash = "sha256-mjABnKhZeLLbSQPelZmi+UKZDEIiXi3c9shC8EG6tfE=";
+    hash = "sha256-ZCimTcAcFLWtmX0c8AqlkFD8KEgciHoNH63qvwArzak=";
   };
 
-  patches = [
-    # Ext.code is backed by a long, not an int. int (with sizeof(int) < sizeof(long)) makes it return the high half
-    # of the long on big-endian, so every code turns 0 or -1 when read.
-    # Fixes TestExt suite, and runtime usage of msgpack.Ext(), on big-endian.
-    # https://github.com/msgspec/msgspec/pull/1135
-    # Remove when version >= 0.22.0
-    (fetchpatch {
-      name = "0001-msgspec-Fix-backing-type-declaration-of-Ext.code.patch";
-      url = "https://github.com/msgspec/msgspec/commit/c24bc7025cbf153edc7d32256ea1279f49f422ea.patch";
-      hash = "sha256-JypmnX55s+wbWzBDsZjsQbkqpE6Cg61GpJ9lSvNrAgY=";
-    })
-  ];
-
   build-system = [
     setuptools
     setuptools-scm
