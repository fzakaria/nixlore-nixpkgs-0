From: "Robin Voetter" <robin@voetter.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] rocmPackages.rocprofiler-register: vendor dependencies
Date: Sun, 05 Apr 2026 01:07:02 +0000
Message-ID: <506820.patch.d547f87a3bf2@nixpkgs.nixlore.dev>
In-Reply-To: <506820@nixpkgs.nixlore.dev>
References: <506820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506820/commits/d547f87a3bf27dd9f7e6da932584124c6c1416ab
X-GitHub-Login: Snektron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream has added patches to work around the final few issues
with vendoring dependencies. These patches are already merged but
not in ROCm 7.2.1. They can be dropped whenever the related ROCm
version is tagged.
---
 .../rocprofiler-register/default.nix          | 31 +++++++++++++++----
 1 file changed, 25 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/rocm-modules/rocprofiler-register/default.nix b/pkgs/development/rocm-modules/rocprofiler-register/default.nix
index ed86ebd612b4..770b29be8f46 100644
--- a/pkgs/development/rocm-modules/rocprofiler-register/default.nix
+++ b/pkgs/development/rocm-modules/rocprofiler-register/default.nix
@@ -5,11 +5,14 @@
   libpciaccess,
   libxml2,
   elfutils,
+  glog,
+  fmt,
   fetchFromGitHub,
   rocmUpdateScript,
   cmake,
   clang,
   python3Packages,
+  fetchpatch,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -24,22 +27,37 @@ stdenv.mkDerivation (finalAttrs: {
       "projects/rocprofiler-register"
       "shared"
     ];
-    fetchSubmodules = true;
-    hash = "sha256-2u5rLLT4Aif0jwAqqlIzrzh9kICJG15nZAslbiL7H9g=";
+    hash = "sha256-XhxED3LHIjxBcSVyyEC3pgg0fyKyfKtHkF7umExSboM=";
   };
   sourceRoot = "${finalAttrs.src.name}/projects/rocprofiler-register";
 
+  patches = [
+    (fetchpatch {
+      # [rocprofiler-sdk][rocprofiler-register] add CPackComponent
+      url = "https://github.com/ROCm/rocm-systems/commit/ef7253365c420ca486f074b9e9119a222e30fea0.patch";
+      hash = "sha256-dwqvZ4AaTcOk2mSnxgHp/NbhjlD8W6KVz1H5ZF4i/Tw=";
+      relative = "projects/rocprofiler-register";
+    })
+    (fetchpatch {
+      # [rocprofiler-register] Fix compilation with system fmt/glog
+      url = "https://github.com/ROCm/rocm-systems/commit/c8ad2522083c6e00539ce5c1c22df766c20084fb.patch";
+      hash = "sha256-VloRKV6kUzIfIInltx/bV1EM0FUfeQZrVAx6qgdsLyg=";
+      relative = "projects/rocprofiler-register";
+    })
+  ];
+
   nativeBuildInputs = [
     cmake
     clang
   ];
 
-  # TODO(@LunNova): use system fmt&glog once upstream fixes flag to not vendor
   buildInputs = [
     numactl
     libpciaccess
     libxml2
     elfutils
+    glog
+    fmt
 
     python3Packages.lxml
     python3Packages.cppheaderparser
@@ -48,9 +66,10 @@ stdenv.mkDerivation (finalAttrs: {
     python3Packages.pandas
   ];
   cmakeFlags = [
-    "-DBUILD_TEST=OFF"
-    "-DROCPROFILER_BUILD_TESTS=0"
-    "-DROCPROFILER_BUILD_SAMPLES=0"
+    "-DROCPROFILER_REGISTER_BUILD_TESTS=0"
+    "-DROCPROFILER_REGISTER_BUILD_SAMPLES=0"
+    "-DROCPROFILER_REGISTER_BUILD_GLOG=OFF"
+    "-DROCPROFILER_REGISTER_BUILD_FMT=OFF"
     # Manually define CMAKE_INSTALL_<DIR>
     # See: https://github.com/NixOS/nixpkgs/pull/197838
     "-DCMAKE_INSTALL_BINDIR=bin"
