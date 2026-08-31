From: =?utf-8?q?Roberto_Di_Remigio_Eik=C3=A5s?= <roberto@totaltrash.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] feat(python3Packages.nanobind_3): init at 3.0.1
Date: Mon, 31 Aug 2026 12:52:33 +0000
Message-ID: <558385.patch.cb5b90d8204b@nixpkgs.nixlore.dev>
In-Reply-To: <558385@nixpkgs.nixlore.dev>
References: <558385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558385/commits/cb5b90d8204b6fa192c20f7891402cc7eaaac91f
X-GitHub-Login: robertodr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Keep nanobind at 2.13.0 for existing consumers.

Assisted-by: Pi:gpt-6.1-sol
---
 .../development/python-modules/nanobind/3.nix | 91 +++++++++++++++++++
 .../python-modules/nanobind/default.nix       |  4 +-
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 95 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/python-modules/nanobind/3.nix

diff --git a/pkgs/development/python-modules/nanobind/3.nix b/pkgs/development/python-modules/nanobind/3.nix
new file mode 100644
index 000000000000..e519c2c22a79
--- /dev/null
+++ b/pkgs/development/python-modules/nanobind/3.nix
@@ -0,0 +1,91 @@
+{
+  lib,
+  stdenv,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  cmake,
+  ninja,
+  pathspec,
+  scikit-build-core,
+
+  # dependencies
+  eigen,
+
+  # tests
+  pytestCheckHook,
+  numpy,
+  scipy,
+  torch,
+  tensorflow-bin,
+  jax,
+  jaxlib,
+
+  nanobind_3,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "nanobind";
+  version = "3.0.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "wjakob";
+    repo = "nanobind";
+    tag = "v${finalAttrs.version}";
+    fetchSubmodules = true;
+    hash = "sha256-VjH2cxjWctd99puD4U1ebnkQZaXF/t3ydtIHroV3BAI=";
+  };
+
+  build-system = [
+    cmake
+    ninja
+    pathspec
+    scikit-build-core
+  ];
+
+  dependencies = [ eigen ];
+
+  dontUseCmakeBuildDir = true;
+
+  # nanobind check requires heavy dependencies such as tensorflow
+  # which are less than ideal to be imported in children packages that
+  # use it as build-system parameter.
+  doCheck = false;
+
+  preCheck = ''
+    # build tests
+    make -j $NIX_BUILD_CORES
+  '';
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    numpy
+    scipy
+    torch
+  ]
+  ++ lib.optionals (lib.meta.availableOn stdenv.hostPlatform tensorflow-bin) [
+    tensorflow-bin
+    jax
+    jaxlib
+  ];
+
+  passthru.tests = {
+    pytest = nanobind_3.overridePythonAttrs { doCheck = true; };
+  };
+
+  meta = {
+    homepage = "https://github.com/wjakob/nanobind";
+    changelog = "https://github.com/wjakob/nanobind/blob/${finalAttrs.src.tag}/docs/changelog.rst";
+    description = "Tiny and efficient C++/Python bindings";
+    longDescription = ''
+      nanobind is a small binding library that exposes C++ types in Python and
+      vice versa. It is reminiscent of Boost.Python and pybind11 and uses
+      near-identical syntax. In contrast to these existing tools, nanobind is
+      more efficient: bindings compile in a shorter amount of time, produce
+      smaller binaries, and have better runtime performance.
+    '';
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ parras ];
+  };
+})
diff --git a/pkgs/development/python-modules/nanobind/default.nix b/pkgs/development/python-modules/nanobind/default.nix
index 6b9688734001..d584c34bd957 100644
--- a/pkgs/development/python-modules/nanobind/default.nix
+++ b/pkgs/development/python-modules/nanobind/default.nix
@@ -26,7 +26,7 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "nanobind";
-  version = "3.0.1";
+  version = "2.13.0";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -34,7 +34,7 @@ buildPythonPackage (finalAttrs: {
     repo = "nanobind";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-VjH2cxjWctd99puD4U1ebnkQZaXF/t3ydtIHroV3BAI=";
+    hash = "sha256-YAqjcVBkuNsXvrAaVmDRLQ1F38UBqdnIf8+OseNBzG4=";
   };
 
   build-system = [
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 451eb04d30b6..34eaeb0d8e89 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11771,6 +11771,8 @@ self: super: with self; {
 
   nanobind = callPackage ../development/python-modules/nanobind { };
 
+  nanobind_3 = callPackage ../development/python-modules/nanobind/3.nix { };
+
   nanoeigenpy = callPackage ../development/python-modules/nanoeigenpy { };
 
   nanoemoji = callPackage ../development/python-modules/nanoemoji { };
