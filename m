From: "Luna Nova" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rocmPackages.triton: remove in favor of python3Packages.triton
Date: Sun, 24 Aug 2025 15:08:30 +0000
Message-ID: <436500.patch.5f54847b0e10@nixpkgs.nixlore.dev>
In-Reply-To: <436500@nixpkgs.nixlore.dev>
References: <436500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436500/commits/5f54847b0e101929eed58439cd9ab7eafccb9327
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2511.section.md          |  2 +
 pkgs/development/rocm-modules/6/default.nix   | 19 ++-----
 .../rocm-modules/6/triton/default.nix         | 56 -------------------
 3 files changed, 6 insertions(+), 71 deletions(-)
 delete mode 100644 pkgs/development/rocm-modules/6/triton/default.nix

diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
index b5576f39dcb3..4179f71d42a0 100644
--- a/doc/release-notes/rl-2511.section.md
+++ b/doc/release-notes/rl-2511.section.md
@@ -93,6 +93,8 @@
 
 - `privatebin` has been updated to `2.0.0`. This release changes configuration defaults including switching the template and removing legacy features. See the [v2.0.0 changelog entry](https://github.com/PrivateBin/PrivateBin/releases/tag/2.0.0) for details on how to upgrade.
 
+- `rocmPackages.triton` has been removed in favor of `python3Packages.triton`.
+
 - `go-mockery` has been updated to v3. For migration instructions see the [upstream documentation](https://vektra.github.io/mockery/latest/v3/). If v2 is still required `go-mockery_v2` has been added but will be removed on or before 2029-12-31 in-line with it's [upstream support lifecycle](https://vektra.github.io/mockery/
 
 - [private-gpt](https://github.com/zylon-ai/private-gpt) service has been removed by lack of maintenance upstream.
diff --git a/pkgs/development/rocm-modules/6/default.nix b/pkgs/development/rocm-modules/6/default.nix
index 47588fd29446..a113ce0925ac 100644
--- a/pkgs/development/rocm-modules/6/default.nix
+++ b/pkgs/development/rocm-modules/6/default.nix
@@ -264,21 +264,6 @@ let
       );
       mpi = self.openmpi;
 
-      triton-llvm = triton-llvm.overrideAttrs {
-        src = fetchFromGitHub {
-          owner = "llvm";
-          repo = "llvm-project";
-          # make sure this matches triton llvm rel branch hash for now
-          # https://github.com/triton-lang/triton/blob/release/3.2.x/cmake/llvm-hash.txt
-          rev = "86b69c31642e98f8357df62c09d118ad1da4e16a";
-          hash = "sha256-W/mQwaLGx6/rIBjdzUTIbWrvGjdh7m4s15f70fQ1/hE=";
-        };
-        pname = "triton-llvm-rocm";
-        patches = [ ]; # FIXME: https://github.com/llvm/llvm-project//commit/84837e3cc1cf17ed71580e3ea38299ed2bfaa5f6.patch doesn't apply, may need to rebase
-      };
-
-      triton = pyPackages.callPackage ./triton { rocmPackages = self; };
-
       ## Meta ##
       # Emulate common ROCm meta layout
       # These are mainly for users. I strongly suggest NOT using these in nixpkgs derivations
@@ -454,6 +439,10 @@ let
       };
     }
     // lib.optionalAttrs config.allowAliases {
+      triton = throw ''
+        'rocmPackages.triton' has been removed. Please use python3Packages.triton
+      ''; # Added 2025-08-24
+
       rocm-thunk = throw ''
         'rocm-thunk' has been removed. It's now part of the ROCm runtime.
       ''; # Added 2025-3-16
diff --git a/pkgs/development/rocm-modules/6/triton/default.nix b/pkgs/development/rocm-modules/6/triton/default.nix
deleted file mode 100644
index 8dc20629a219..000000000000
--- a/pkgs/development/rocm-modules/6/triton/default.nix
+++ /dev/null
@@ -1,56 +0,0 @@
-{
-  triton-no-cuda,
-  rocmPackages,
-  fetchFromGitHub,
-}:
-(triton-no-cuda.override (_old: {
-  inherit rocmPackages;
-  rocmSupport = true;
-  stdenv = rocmPackages.llvm.rocmClangStdenv;
-  llvm = rocmPackages.triton-llvm;
-})).overridePythonAttrs
-  (old: {
-    doCheck = false;
-    stdenv = rocmPackages.llvm.rocmClangStdenv;
-    version = "3.2.0";
-    src = fetchFromGitHub {
-      owner = "triton-lang";
-      repo = "triton";
-      rev = "9641643da6c52000c807b5eeed05edaec4402a67"; # "release/3.2.x";
-      hash = "sha256-V1lpARwOLn28ZHfjiWR/JJWGw3MB34c+gz6Tq1GOVfo=";
-    };
-    buildInputs = old.buildInputs ++ [
-      rocmPackages.clr
-    ];
-    dontStrip = true;
-    env = old.env // {
-      CXXFLAGS = "-O3 -I${rocmPackages.clr}/include -I/build/source/third_party/triton/third_party/nvidia/backend/include";
-      TRITON_OFFLINE_BUILD = 1;
-    };
-    patches = [ ];
-    postPatch = ''
-      # Remove nvidia backend so we don't depend on unfree nvidia headers
-      # when we only want to target ROCm
-      rm -rf third_party/nvidia
-      substituteInPlace CMakeLists.txt \
-        --replace-fail "add_subdirectory(test)" ""
-      sed -i '/nvidia\|NVGPU\|registerConvertTritonGPUToLLVMPass\|mlir::test::/Id' bin/RegisterTritonDialects.h
-      sed -i '/TritonTestAnalysis/Id' bin/CMakeLists.txt
-      substituteInPlace python/setup.py \
-        --replace-fail 'backends = [*BackendInstaller.copy(["nvidia", "amd"]), *BackendInstaller.copy_externals()]' \
-        'backends = [*BackendInstaller.copy(["amd"]), *BackendInstaller.copy_externals()]'
-      find . -type f -exec sed -i 's|[<]cupti.h[>]|"cupti.h"|g' {} +
-      find . -type f -exec sed -i 's|[<]cuda.h[>]|"cuda.h"|g' {} +
-      # remove any downloads
-      substituteInPlace python/setup.py \
-        --replace-fail "[get_json_package_info()]" "[]"\
-        --replace-fail "[get_llvm_package_info()]" "[]"\
-        --replace-fail "curr_version != version" "False"
-      # Don't fetch googletest
-      substituteInPlace cmake/AddTritonUnitTest.cmake \
-        --replace-fail 'include(''${PROJECT_SOURCE_DIR}/unittest/googletest.cmake)' "" \
-        --replace-fail "include(GoogleTest)" "find_package(GTest REQUIRED)"
-      substituteInPlace third_party/amd/backend/compiler.py \
-        --replace-fail '"/opt/rocm/llvm/bin/ld.lld"' "os.environ['ROCM_PATH']"' + "/llvm/bin/ld.lld"'
-    '';
-  })
