From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.nanobind_3: init at 3.1.0
Date: Sun, 20 Sep 2026 16:07:09 +0000
Message-ID: <565275.patch.b259bbba34a4@nixpkgs.nixlore.dev>
In-Reply-To: <565275@nixpkgs.nixlore.dev>
References: <565275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565275/commits/b259bbba34a4468602db673009a99631ce3921c0
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/nanobind_3/default.nix     | 92 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 94 insertions(+)
 create mode 100644 pkgs/development/python-modules/nanobind_3/default.nix

diff --git a/pkgs/development/python-modules/nanobind_3/default.nix b/pkgs/development/python-modules/nanobind_3/default.nix
new file mode 100644
index 000000000000..b880b652ba1b
--- /dev/null
+++ b/pkgs/development/python-modules/nanobind_3/default.nix
@@ -0,0 +1,92 @@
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
+  version = "3.1.0";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "wjakob";
+    repo = "nanobind";
+    tag = "v${finalAttrs.version}";
+    fetchSubmodules = true;
+    hash = "sha256-k7TIsx+BcOaZKC01cMs4ZqCWG2uWbx1TkilbMq1qkdI=";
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
+  # build tests
+  preCheck = ''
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
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5eec94d87099..865faaee7378 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11870,6 +11870,8 @@ self: super: with self; {
 
   nanobind = callPackage ../development/python-modules/nanobind { };
 
+  nanobind_3 = callPackage ../development/python-modules/nanobind_3 { };
+
   nanoeigenpy = callPackage ../development/python-modules/nanoeigenpy { };
 
   nanoemoji = callPackage ../development/python-modules/nanoemoji { };
