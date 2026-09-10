From: "Sergei Volkov" <taranarmo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] julia_113: init at 1.13.1
Date: Thu, 10 Sep 2026 09:31:27 +0000
Message-ID: <561865.patch.c82d70bc3505@nixpkgs.nixlore.dev>
In-Reply-To: <561865@nixpkgs.nixlore.dev>
References: <561865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561865/commits/c82d70bc35056881429502f66ca79f206d42ccf5
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/julia/default.nix  | 22 +++++++++++++++++++
 .../patches/1.13/0001-llvm-zlib-rpath.patch   | 19 ++++++++++++++++
 pkgs/top-level/all-packages.nix               |  3 ++-
 3 files changed, 43 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/compilers/julia/patches/1.13/0001-llvm-zlib-rpath.patch

diff --git a/pkgs/development/compilers/julia/default.nix b/pkgs/development/compilers/julia/default.nix
index 01d2f078c986..89edbf8cfdd3 100644
--- a/pkgs/development/compilers/julia/default.nix
+++ b/pkgs/development/compilers/julia/default.nix
@@ -113,4 +113,26 @@ in
           { }
       )
   );
+  julia_113 = wrapJulia (
+    callPackage
+      (import ./generic.nix {
+        version = "1.13.1";
+        hash = "sha256-HCAGvO16H4tsklmO9lt7JPx0rqrcU1NaReTGGXABBXw=";
+        patches = [
+          # Upstream only sets CMAKE_BUILD_RPATH on Darwin (JuliaLang/julia#63103).
+          # On Linux in the Nix sandbox, intermediate build tools like llvm-min-tblgen
+          # need build_shlibdir in RPATH to find bundled libz/libzstd during LLVM compilation.
+          ./patches/1.13/0001-llvm-zlib-rpath.patch
+        ];
+      })
+      (
+        if stdenv.cc.isGNU then
+          {
+            stdenv = gcc14Stdenv;
+            gfortran = gfortran14;
+          }
+        else
+          { }
+      )
+  );
 }
diff --git a/pkgs/development/compilers/julia/patches/1.13/0001-llvm-zlib-rpath.patch b/pkgs/development/compilers/julia/patches/1.13/0001-llvm-zlib-rpath.patch
new file mode 100644
index 000000000000..bb7eb3a4c6d4
--- /dev/null
+++ b/pkgs/development/compilers/julia/patches/1.13/0001-llvm-zlib-rpath.patch
@@ -0,0 +1,19 @@
+From: Sergei Volkov <taranarmo@gmail.com>
+Subject: [PATCH] llvm: add zlib and zstd build rpath
+
+When building LLVM as part of Julia source build, intermediate build tools
+like llvm-min-tblgen dynamically link against zlib/zstd located in build_shlibdir.
+Upstream (JuliaLang/julia#63103) added CMAKE_BUILD_RPATH only for Darwin,
+so on Linux in the Nix build sandbox these tools fail to load libz.so.1 unless
+build_shlibdir is also added to CMAKE_BUILD_RPATH.
+
+--- a/deps/llvm.mk
++++ b/deps/llvm.mk
+@@ -108,6 +108,7 @@ LLVM_CMAKE += -DLLVM_EXPERIMENTAL_TARGETS_TO_BUILD:STRING="$(LLVM_EXPERIMENTAL_T
+ LLVM_CMAKE += -DLLVM_ENABLE_LIBXML2=OFF -DLLVM_HOST_TRIPLE="$(or $(XC_HOST),$(BUILD_MACHINE))"
+ LLVM_CMAKE += -DLLVM_ENABLE_ZLIB=FORCE_ON -DZLIB_ROOT="$(build_prefix)"
+ LLVM_CMAKE += -DLLVM_ENABLE_ZSTD=FORCE_ON -DZSTD_ROOT="$(build_prefix)"
++LLVM_CMAKE += -DCMAKE_BUILD_RPATH="$(build_shlibdir)"
+ ifeq ($(USE_POLLY_ACC),1)
+ LLVM_CMAKE += -DPOLLY_ENABLE_GPGPU_CODEGEN=ON
+ endif
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 80f8d29dfe79..d6e853c43181 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3822,10 +3822,11 @@ with pkgs;
     julia_110
     julia_111
     julia_112
+    julia_113
     ;
 
   julia-lts = julia_110-bin;
-  julia-stable = julia_112;
+  julia-stable = julia_113;
   julia = julia-stable;
 
   julia-lts-bin = julia_110-bin;
