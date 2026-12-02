From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.torchcodec: 0.17.0 -> 1.0.0
Date: Wed, 02 Dec 2026 12:47:06 +0000
Message-ID: <596590.patch.5d58d4972f15@nixpkgs.nixlore.dev>
In-Reply-To: <596590@nixpkgs.nixlore.dev>
References: <596590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596590/commits/5d58d4972f15654c830d39205a82e83805d43d25
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/meta-pytorch/torchcodec/compare/v0.17.0...v1.0.0

Changelog: https://github.com/meta-pytorch/torchcodec/releases/tag/v1.0.0
---
 pkgs/development/python-modules/torchcodec/default.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/torchcodec/default.nix b/pkgs/development/python-modules/torchcodec/default.nix
index 6519b2802cb1..d1f343f23c5f 100644
--- a/pkgs/development/python-modules/torchcodec/default.nix
+++ b/pkgs/development/python-modules/torchcodec/default.nix
@@ -19,7 +19,6 @@
   # build-system
   cmake,
   ninja,
-  pybind11,
   scikit-build-core,
   torch,
 
@@ -38,7 +37,7 @@ let
   # unconditionally FetchContent-downloads a prebuilt tarball from S3.
   # Point FetchContent at our own libavif instead, which it expects to find as `include/` and
   # `lib/libavif.so.16` under a single root.
-  # https://github.com/meta-pytorch/torchcodec/blob/v0.17.0/src/torchcodec/_core/fetch_avif_from_s3.cmake
+  # https://github.com/meta-pytorch/torchcodec/blob/v1.0.0/src/torchcodec/_core/fetch_avif_from_s3.cmake
   libavif-root = symlinkJoin {
     name = "libavif-root";
     paths = [
@@ -49,14 +48,14 @@ let
 in
 buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
   pname = "torchcodec";
-  version = "0.17.0";
+  version = "1.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "meta-pytorch";
     repo = "torchcodec";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-IvxVtbH43RpJ4HZ8r/g6/+Ab5xBRk9uQUSIi1Af78O0=";
+    hash = "sha256-CCJrx8DguVCKGHBkAb7Q0B4jm7IBBNB5puFGKcrOtAk=";
   };
 
   postPatch = ''
@@ -117,7 +116,6 @@ buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
   build-system = [
     cmake
     ninja
-    pybind11
     scikit-build-core
     torch
   ];
