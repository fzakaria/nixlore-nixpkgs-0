From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.pynng: 0.8.1-unstable-2025-05-14 -> 0.9.0-unstable-2026-03-22
Date: Thu, 03 Sep 2026 06:45:08 +0000
Message-ID: <559403.patch.b3ec31093862@nixpkgs.nixlore.dev>
In-Reply-To: <559403@nixpkgs.nixlore.dev>
References: <559403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559403/commits/b3ec31093862f81e68ccf6d5a606b5132bbc221c
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/codypiersall/pynng/compare/2179328f8a858bbb3e177f66ac132bde4a5aa859...fb03025298dd40ea49fdeb0034ce6bfff055bce3
---
 .../python-modules/pynng/default.nix          | 78 ++++++++++++-------
 1 file changed, 51 insertions(+), 27 deletions(-)

diff --git a/pkgs/development/python-modules/pynng/default.nix b/pkgs/development/python-modules/pynng/default.nix
index 40834e556e0f..45aa1dff4e48 100644
--- a/pkgs/development/python-modules/pynng/default.nix
+++ b/pkgs/development/python-modules/pynng/default.nix
@@ -3,8 +3,11 @@
   cmake,
   ninja,
   buildPythonPackage,
+  applyPatches,
   fetchFromGitHub,
-  setuptools,
+  isPyPy,
+  scikit-build-core,
+  headerkit,
   setuptools-scm,
   cffi,
   sniffio,
@@ -14,34 +17,56 @@
   pytest-asyncio,
 }:
 let
-  nng = fetchFromGitHub {
-    owner = "nanomsg";
-    repo = "nng";
-    tag = "v1.6.0";
-    hash = "sha256-Kq8QxPU6SiTk0Ev2IJoktSPjVOlAS4/e1PQvw2+e8UA=";
+  src = fetchFromGitHub {
+    owner = "codypiersall";
+    repo = "pynng";
+    rev = "fb03025298dd40ea49fdeb0034ce6bfff055bce3";
+    hash = "sha256-ujSi8pjOVS4OzYUQdX/b568OJncrvABiReItkJcnsME=";
+  };
+
+  nng = applyPatches {
+    src = fetchFromGitHub {
+      owner = "nanomsg";
+      repo = "nng";
+      tag = "v1.11";
+      hash = "sha256-yH/iK/DuVff2qby/wk6jJ9Tsmxrl9eMrb9bOxCzvmdA=";
+    };
+    patches = [ "${src}/patches/nng-mbedtls-hostname.patch" ];
   };
 
   mbedtls = fetchFromGitHub {
     owner = "ARMmbed";
     repo = "mbedtls";
-    tag = "v3.5.1";
-    hash = "sha256-HxsHcGbSExp1aG5yMR/J3kPL4zqnmNoN5T5wfV3APaw=";
+    tag = "v3.6.5";
+    hash = "sha256-CAMksh7i4mg5zVTYLB/SZWFVmgQBMhPnislLCD9j7+o=";
+    fetchSubmodules = true;
   };
-
 in
-buildPythonPackage {
+buildPythonPackage (finalAttrs: {
   pname = "pynng";
-  version = "0.8.1-unstable-2025-05-14";
+  version = "0.9.0-unstable-2026-03-22";
   pyproject = true;
 
-  src = fetchFromGitHub {
-    owner = "codypiersall";
-    repo = "pynng";
-    rev = "2179328f8a858bbb3e177f66ac132bde4a5aa859";
-    hash = "sha256-TxIVcqc+4bro+krc1AWgLdZKGGuQ2D6kybHnv5z1oHg=";
-  };
+  disabled = isPyPy;
+
+  inherit src;
+
+  postPatch =
+    let
+      version = lib.head (lib.strings.splitString "-" finalAttrs.version);
+    in
+    ''
+      substituteInPlace pyproject.toml \
+        --replace-fail 'dynamic = ["version"]' 'version = "${version}"' \
+        --replace-fail '"cffi_buildtool",' ""
 
-  env.SETUPTOOLS_SCM_PRETEND_VERSION = "0.8.1";
+      substituteInPlace CMakeLists.txt \
+        --replace-fail "cffi_buildtool" "cffi.gen_src"
+
+      substituteInPlace build_pynng.py \
+        --replace-fail "ffibuilder.cdef(cdef_content + callbacks)" \
+        'ffibuilder.cdef(cdef_content.replace("enum nng_pipe_ev", "nng_pipe_ev") + callbacks)'
+    '';
 
   nativeBuildInputs = [
     cmake
@@ -49,18 +74,17 @@ buildPythonPackage {
   ];
 
   build-system = [
-    setuptools
+    scikit-build-core
+    cffi
+    headerkit
     setuptools-scm
   ];
 
-  preBuild = ''
-    cp -r ${mbedtls} mbedtls
-    chmod -R +w mbedtls
-    cp -r ${nng} nng
-    chmod -R +w nng
-  '';
-
   dontUseCmakeConfigure = true;
+  cmakeFlags = [
+    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_NNG" "${nng}")
+    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_MBEDTLS" "${mbedtls}")
+  ];
 
   dependencies = [
     cffi
@@ -80,4 +104,4 @@ buildPythonPackage {
     maintainers = with lib.maintainers; [ afermg ];
     platforms = lib.platforms.all;
   };
-}
+})
