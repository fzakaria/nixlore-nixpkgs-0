From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] taco: fix build
Date: Sat, 25 Apr 2026 20:20:39 +0000
Message-ID: <513449.patch.3dea0fd4378b@nixpkgs.nixlore.dev>
In-Reply-To: <513449@nixpkgs.nixlore.dev>
References: <513449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513449/commits/3dea0fd4378bc91cb0937341b6a59db8cf093e01
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/taco/package.nix   | 83 ------------------------------
 pkgs/by-name/ta/taco/taco.patch    | 13 -----
 pkgs/top-level/aliases.nix         |  1 +
 pkgs/top-level/python-aliases.nix  |  1 +
 pkgs/top-level/python-packages.nix |  7 ---
 5 files changed, 2 insertions(+), 103 deletions(-)
 delete mode 100644 pkgs/by-name/ta/taco/package.nix
 delete mode 100644 pkgs/by-name/ta/taco/taco.patch

diff --git a/pkgs/by-name/ta/taco/package.nix b/pkgs/by-name/ta/taco/package.nix
deleted file mode 100644
index 4dd472fd36b1..000000000000
--- a/pkgs/by-name/ta/taco/package.nix
+++ /dev/null
@@ -1,83 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  cmake,
-  python3,
-  llvmPackages,
-  enablePython ? false,
-  python ? python3,
-}:
-
-let
-  pyEnv = python.withPackages (
-    p: with p; [
-      numpy
-      scipy
-      distutils
-    ]
-  );
-
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "taco";
-  version = "unstable-2022-08-02";
-
-  src = fetchFromGitHub {
-    owner = "tensor-compiler";
-    repo = "taco";
-    rev = "2b8ece4c230a5f0f0a74bc6f48e28edfb6c1c95e";
-    fetchSubmodules = true;
-    hash = "sha256-PnBocyRLiLALuVS3Gkt/yJeslCMKyK4zdsBI8BFaTSg=";
-  };
-
-  src-new-pybind11 = python.pkgs.pybind11.src;
-
-  postPatch = ''
-    rm -rf python_bindings/pybind11/*
-    cp -r ${finalAttrs.src-new-pybind11}/* python_bindings/pybind11
-    find python_bindings/pybind11 -exec chmod +w {} \;
-
-    # CMake4 no longer support version < 3.5
-    substituteInPlace CMakeLists.txt --replace-fail \
-      "cmake_minimum_required(VERSION 3.4.0 FATAL_ERROR)" \
-      "cmake_minimum_required(VERSION 3.5)"
-    substituteInPlace apps/tensor_times_vector/CMakeLists.txt --replace-fail \
-      "cmake_minimum_required(VERSION 2.8.12)" \
-      "cmake_minimum_required(VERSION 3.5)"
-  '';
-
-  # Remove test cases from cmake build as they violate modern C++ expectations
-  patches = [ ./taco.patch ];
-
-  nativeBuildInputs = [ cmake ];
-
-  buildInputs = lib.optional stdenv.hostPlatform.isDarwin llvmPackages.openmp;
-
-  propagatedBuildInputs = lib.optional enablePython pyEnv;
-
-  cmakeFlags = [
-    "-DOPENMP=ON"
-  ]
-  ++ lib.optional enablePython "-DPYTHON=ON";
-
-  postInstall = lib.strings.optionalString enablePython ''
-    mkdir -p $out/${python.sitePackages}
-    cp -r lib/pytaco $out/${python.sitePackages}/.
-  '';
-
-  # The standard CMake test suite fails a single test of the CLI interface.
-  doCheck = false;
-
-  # Cython somehow gets built with references to /build/.
-  # However, the python module works flawlessly.
-  dontFixup = enablePython;
-
-  meta = {
-    description = "Computes sparse tensor expressions on CPUs and GPUs";
-    mainProgram = "taco";
-    license = lib.licenses.mit;
-    homepage = "https://github.com/tensor-compiler/taco";
-    maintainers = [ lib.maintainers.sheepforce ];
-  };
-})
diff --git a/pkgs/by-name/ta/taco/taco.patch b/pkgs/by-name/ta/taco/taco.patch
deleted file mode 100644
index 1fc61c2aa5ad..000000000000
--- a/pkgs/by-name/ta/taco/taco.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/test/tests-tensor_types.cpp b/test/tests-tensor_types.cpp
-index 39d1b30a..c507da81 100644
---- a/test/tests-tensor_types.cpp
-+++ b/test/tests-tensor_types.cpp
-@@ -45,7 +45,7 @@ TYPED_TEST_P(VectorTensorTest, types) {
-   ASSERT_EQ(t, a.getComponentType());
-   ASSERT_EQ(1, a.getOrder());
-   ASSERT_EQ(5, a.getDimension(0));
--  map<vector<int>,TypeParam> vals = {{{0}, 1.0}, {{2}, 2.0}};
-+  map<vector<int>,TypeParam> vals = {{{0}, (TypeParam)1.0}, {{2}, (TypeParam)2.0}};
-   for (auto& val : vals) {
-     a.insert(val.first, val.second);
-   }
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index ea0765fc7464..83f81447219e 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1944,6 +1944,7 @@ mapAliases {
   synth = throw "'synth' has been removed because it is unmaintained"; # Added 2025-11-15
   system = warnAlias "'system' has been renamed to/replaced by 'stdenv.hostPlatform.system'" stdenv.hostPlatform.system; # Converted to warning 2025-10-28
   t1lib = throw "'t1lib' has been removed as it was broken and unmaintained upstream."; # Added 2025-06-11
+  taco = throw "'taco' has been removed as it was broken"; # Added 2026-04-25
   tamgamp.lv2 = tamgamp-lv2; # Added 2025-09-27
   taplo-cli = throw "'taplo-cli' has been renamed to/replaced by 'taplo'"; # Converted to throw 2025-10-27
   taplo-lsp = throw "'taplo-lsp' has been renamed to/replaced by 'taplo'"; # Converted to throw 2025-10-27
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index ae8183aec273..88ee88db73e8 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -570,6 +570,7 @@ mapAliases {
   systembridge = throw "systembridge has been removed because it is unmaintained upstream"; # Added 2025-11-23
   systemd = throw "systemd was removed because it was misnamed; use systemd-python instead"; # added 2025-11-09
   sysv_ipc = throw "'sysv_ipc' has been renamed to/replaced by 'sysv-ipc'"; # Converted to throw 2025-10-29
+  taco = throw "'taco' has been removed as it was broken"; # Added 2026-04-25
   tbm-utils = throw "'tbm-utils' has been removed as it is unmaintained since 2020"; # Added 2026-03-12
   tensorflow-bin_2 = throw "'tensorflow-bin_2' has been renamed to/replaced by 'tensorflow-bin'"; # Converted to throw 2025-10-29
   tensorflow-build_2 = throw "'tensorflow-build_2' has been renamed to/replaced by 'tensorflow-build'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d66783552dc8..78a16bb8bf00 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18996,13 +18996,6 @@ self: super: with self; {
 
   tabview = callPackage ../development/python-modules/tabview { };
 
-  taco = toPythonModule (
-    pkgs.taco.override {
-      inherit (self) python;
-      enablePython = true;
-    }
-  );
-
   tadasets = callPackage ../development/python-modules/tadasets { };
 
   tag-expressions = callPackage ../development/python-modules/tag-expressions { };
