From: "thesn10" <38666407+thesn10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python3Packages.sourmash: fix build with system zstd
Date: Fri, 13 Nov 2026 17:58:29 +0000
Message-ID: <587784.patch.a5fece6d4fa1@nixpkgs.nixlore.dev>
In-Reply-To: <587784@nixpkgs.nixlore.dev>
References: <587784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587784/commits/a5fece6d4fa1ff3534b70fa472f59a1cbd4366a9
X-GitHub-Login: thesn10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cause: zstd-sys needs a system libzstd since #537108 made cargoSetupHook force system libraries, and the package did not provide one. Inside the Python package set `zstd` is the Python binding, so `pkgs.zstd` has to be passed explicitly.

Fix: add zstd to buildInputs and pkg-config to nativeBuildInputs, pass pkgs.zstd in python-packages.nix, and relax the cachetools<7 pin with pythonRelaxDeps (upstream main already allows <8; 4.9.4 is the latest release).

Assisted-by: Claude Code (claude-sonnet-5-5)
---
 .../python-modules/sourmash/default.nix        | 18 +++++++++++++-----
 pkgs/top-level/python-packages.nix             |  2 +-
 2 files changed, 14 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/sourmash/default.nix b/pkgs/development/python-modules/sourmash/default.nix
index 562f75989cce..55764a22252a 100644
--- a/pkgs/development/python-modules/sourmash/default.nix
+++ b/pkgs/development/python-modules/sourmash/default.nix
@@ -5,7 +5,9 @@
   pythonAtLeast,
   stdenv,
   rustPlatform,
+  pkg-config,
   rocksdb_9_10,
+  zstd,
   bitstring,
   cachetools,
   cffi,
@@ -38,19 +40,25 @@ buildPythonPackage rec {
     hash = "sha256-/tVuR31T38/xx1+jglSGECAT1GmQEddQp9o6zAqlPyY=";
   };
 
-  nativeBuildInputs = with rustPlatform; [
-    cargoSetupHook
-    maturinBuildHook
-    bindgenHook
+  nativeBuildInputs = [
+    pkg-config
+    rustPlatform.cargoSetupHook
+    rustPlatform.maturinBuildHook
+    rustPlatform.bindgenHook
   ];
 
-  buildInputs = [ iconv ];
+  buildInputs = [
+    iconv
+    zstd
+  ];
 
   env = {
     ROCKSDB_INCLUDE_DIR = "${rocksdb}/include";
     ROCKSDB_LIB_DIR = "${rocksdb}/lib";
   };
 
+  pythonRelaxDeps = [ "cachetools" ];
+
   propagatedBuildInputs = [
     bitstring
     cachetools
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a57d779ea1fa..bfb11fdda41b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -19697,7 +19697,7 @@ self: super: with self; {
 
   soupsieve = callPackage ../development/python-modules/soupsieve { };
 
-  sourmash = callPackage ../development/python-modules/sourmash { };
+  sourmash = callPackage ../development/python-modules/sourmash { inherit (pkgs) zstd; };
 
   soxr = callPackage ../development/python-modules/soxr { libsoxr = pkgs.soxr; };
 
