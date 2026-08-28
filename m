From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyopencl: 2026.1.2 -> 2026.1.4
Date: Fri, 28 Aug 2026 14:48:39 +0000
Message-ID: <557412.patch.e2c743f532ca@nixpkgs.nixlore.dev>
In-Reply-To: <557412@nixpkgs.nixlore.dev>
References: <557412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557412/commits/e2c743f532ca0f861da91e22b0bb6bae33b292c6
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/inducer/pyopencl/compare/v2026.1.2...v2026.1.4

Changelog: https://github.com/inducer/pyopencl/releases/tag/v2026.1.4
---
 .../python-modules/pyopencl/default.nix        | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/pyopencl/default.nix b/pkgs/development/python-modules/pyopencl/default.nix
index 8498f234c4e9..b713552d50bb 100644
--- a/pkgs/development/python-modules/pyopencl/default.nix
+++ b/pkgs/development/python-modules/pyopencl/default.nix
@@ -30,17 +30,25 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyopencl";
-  version = "2026.1.2";
+  version = "2026.1.4";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "inducer";
     repo = "pyopencl";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-n1xdJbq+RPW2p8MNc6YA9+GlYokSbW8llbCFFv1wCcE=";
+    hash = "sha256-jYonctlEmvfZoY8n5eNfh5XQdUPrZRGcKzFVUP78eUk=";
   };
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail \
+        "nanobind >=3.0" \
+        "nanobind"
+  '';
+
   build-system = [
     cmake
     nanobind
@@ -72,9 +80,9 @@ buildPythonPackage (finalAttrs: {
   ];
 
   env = {
-    CL_INC_DIR = "${opencl-headers}/include";
-    CL_LIB_DIR = "${ocl-icd}/lib";
-    CL_LIBNAME = "${ocl-icd}/lib/libOpenCL${stdenv.hostPlatform.extensions.sharedLibrary}";
+    CL_INC_DIR = "${lib.getInclude opencl-headers}/include";
+    CL_LIB_DIR = "${lib.getLib ocl-icd}/lib";
+    CL_LIBNAME = "${lib.getLib ocl-icd}/lib/libOpenCL${stdenv.hostPlatform.extensions.sharedLibrary}";
   };
 
   preCheck = ''
