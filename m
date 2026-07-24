From: "jthulhu" <jthulhu@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] lean4: 4.30.0 -> 4.33.0
Date: Fri, 24 Jul 2026 17:43:47 +0000
Message-ID: <545312.patch.890d0fe013fc@nixpkgs.nixlore.dev>
In-Reply-To: <545312@nixpkgs.nixlore.dev>
References: <545312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545312/commits/890d0fe013fc232947d42f9375de122ce962b411
X-GitHub-Login: jthulhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes:
- https://lean-lang.org/doc/reference/latest/releases/v4.33.0
- https://lean-lang.org/doc/reference/latest/releases/v4.32.2
- https://lean-lang.org/doc/reference/latest/releases/v4.32.1
- https://lean-lang.org/doc/reference/latest/releases/v4.32.0
- https://lean-lang.org/doc/reference/latest/releases/v4.31.0

Co-authored-by: Niklas Halonen <niklas.2.halonen@aalto.fi>
Co-authored-by: Anthony Wang <a@unnamed.website>
---
 pkgs/by-name/le/lean4/mimalloc.patch          | 17 ----
 pkgs/by-name/le/lean4/package.nix             | 78 ++++++++++++++-----
 pkgs/development/lean-modules/Cli/default.nix |  4 +-
 .../lean-modules/LeanSearchClient/default.nix |  6 +-
 pkgs/development/lean-modules/Qq/default.nix  |  6 +-
 .../lean-modules/aesop/default.nix            |  6 +-
 .../lean-modules/batteries/default.nix        |  6 +-
 .../lean-modules/importGraph/default.nix      |  6 +-
 .../lean-modules/lean4/default.nix            | 57 +++++++++++---
 .../lean-modules/mathlib/default.nix          |  4 +-
 .../lean-modules/plausible/default.nix        |  6 +-
 .../lean-modules/proofwidgets/default.nix     |  8 +-
 12 files changed, 129 insertions(+), 75 deletions(-)
 delete mode 100644 pkgs/by-name/le/lean4/mimalloc.patch

diff --git a/pkgs/by-name/le/lean4/mimalloc.patch b/pkgs/by-name/le/lean4/mimalloc.patch
deleted file mode 100644
index d69ae4eaae87..000000000000
--- a/pkgs/by-name/le/lean4/mimalloc.patch
+++ /dev/null
@@ -1,17 +0,0 @@
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -80,11 +80,7 @@
-   ExternalProject_add(
-     mimalloc
-     PREFIX mimalloc
--    GIT_REPOSITORY https://github.com/microsoft/mimalloc
--    GIT_TAG v2.2.3
--    # just download, we compile it as part of each stage as it is small
--    CONFIGURE_COMMAND ""
--    BUILD_COMMAND ""
-+    SOURCE_DIR "MIMALLOC-SRC"
-     INSTALL_COMMAND ""
-   )
-   list(APPEND EXTRA_DEPENDS mimalloc)
- endif()
- 
diff --git a/pkgs/by-name/le/lean4/package.nix b/pkgs/by-name/le/lean4/package.nix
index 8d98ebd2c356..f56360a0646f 100644
--- a/pkgs/by-name/le/lean4/package.nix
+++ b/pkgs/by-name/le/lean4/package.nix
@@ -4,11 +4,13 @@
   cmake,
   cctools,
   fetchFromGitHub,
+  fetchpatch,
   git,
   gmp,
   cadical,
   leangz,
   makeWrapper,
+  openssl,
   pkg-config,
   libuv,
   enableMimalloc ? true,
@@ -20,7 +22,55 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "lean4";
-  version = "4.30.0";
+  version = "4.33.0";
+
+  src = fetchFromGitHub {
+    owner = "leanprover";
+    repo = "lean4";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-avTsPLjouuxejTb1kVqbNbhI9CKZuqhGINAy3TaRNcE=";
+  };
+
+  patches = [
+    # `lean_alloc_small_object` handles sizes up to 4096, but passes them to `mi_malloc_small`,
+    # which is only valid up to `MI_SMALL_SIZE_MAX` (1024), corrupting the heap and making `lean`
+    # segfault at random (e.g. while building mathlib):
+    # https://github.com/leanprover/lean4/issues/14148
+    # Fixed upstream in https://github.com/leanprover/lean4/pull/7786, after the 4.33.0 cut.
+    (fetchpatch {
+      name = "mi_malloc_small-size-overflow.patch";
+      url = "https://github.com/leanprover/lean4/commit/171f24d1c7ca8a24ce8a7b305330c33ead7a08df.patch";
+      excludes = [ "CMakeLists.txt" ];
+      hash = "sha256-KcXtyogTUE6ri+Scdxkw1Zv/XnWZcMGutUpwCvR1EmM=";
+    })
+
+    # `ST.Ref.swap` racing against `ST.Ref.get` decrements the wrong object, freeing it while it is
+    # still referenced. Same symptom as above, but only under heavy parallelism:
+    # https://github.com/leanprover/lean4/issues/14584
+    (fetchpatch {
+      name = "st-ref-swap-cas.patch";
+      url = "https://github.com/leanprover/lean4/commit/8f0ceabca35e829d3be972645b6b29d4ddfb4ee8.patch";
+      hash = "sha256-P8o1IV4x8v3DzNl5SX/XFbdlsdb5YiI5YTH2UeWCutk=";
+    })
+  ]
+  # The prebuilt bootstrap compiler in `stage0` carries its own copy of the runtime, and hits both
+  # bugs above while building stage1, so it needs them too.
+  ++ [
+    (fetchpatch {
+      name = "mi_malloc_small-size-overflow-stage0.patch";
+      url = "https://github.com/leanprover/lean4/commit/171f24d1c7ca8a24ce8a7b305330c33ead7a08df.patch";
+      relative = "src";
+      extraPrefix = "stage0/src/";
+      hash = "sha256-/jxBVn6i59aDCvJWDqzu3OHxcOkDIka/FPhzvRGY/IU=";
+    })
+    (fetchpatch {
+      name = "st-ref-swap-cas-stage0.patch";
+      url = "https://github.com/leanprover/lean4/commit/8f0ceabca35e829d3be972645b6b29d4ddfb4ee8.patch";
+      relative = "src";
+      extraPrefix = "stage0/src/";
+      hash = "sha256-oivqD35FwPokjDt7tZ3Id8z8sEGYA49CzEGcwb9fAJ0=";
+    })
+  ];
 
   # Using a vendored version rather than nixpkgs' version to match the exact version required by
   # Lean.  Apparently, even a slight version change can impact greatly the final performance.
@@ -31,33 +81,19 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-B0gngv16WFLBtrtG5NqA2m5e95bYVcQraeITcOX9A74=";
   };
 
-  src = fetchFromGitHub {
-    owner = "leanprover";
-    repo = "lean4";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-YTsfIppd6km7wOjAxRH5KMPsW++ztFDCJT2up72J86Q=";
-  };
-
   postPatch =
     let
       pattern = "\${LEAN_BINARY_DIR}/../mimalloc/src/mimalloc";
     in
     ''
-      substituteInPlace src/CMakeLists.txt \
-        --replace-fail 'set(GIT_SHA1 "")' 'set(GIT_SHA1 "${finalAttrs.src.tag}")'
-
-      # Remove tests that fails in sandbox.
-      # It expects `sourceRoot` to be a git repository.
-      rm -rf src/lake/examples/git/
-    ''
-    + (lib.optionalString enableMimalloc ''
-      substituteInPlace CMakeLists.txt \
-        --replace-fail 'MIMALLOC-SRC' '${finalAttrs.mimalloc-src}'
       for file in stage0/src/CMakeLists.txt stage0/src/runtime/CMakeLists.txt src/CMakeLists.txt src/runtime/CMakeLists.txt; do
         substituteInPlace "$file" \
           --replace-fail '${pattern}' '${finalAttrs.mimalloc-src}'
       done
-    '');
+      # Remove tests that fails in sandbox.
+      # It expects `sourceRoot` to be a git repository.
+      rm -rf src/lake/examples/git/
+    '';
 
   preConfigure = ''
     patchShebangs stage0/src/bin/ src/bin/
@@ -75,6 +111,7 @@ stdenv.mkDerivation (finalAttrs: {
     gmp
     libuv
     cadical'
+    openssl
   ];
 
   postInstall = ''
@@ -87,13 +124,12 @@ stdenv.mkDerivation (finalAttrs: {
     perl
   ];
 
-  patches = [ ./mimalloc.patch ];
-
   cmakeFlags = [
     "-DUSE_GITHASH=OFF"
     "-DINSTALL_LICENSE=OFF"
     "-DINSTALL_CADICAL=OFF"
     "-DUSE_MIMALLOC=${if enableMimalloc then "ON" else "OFF"}"
+    "-DFETCHCONTENT_SOURCE_DIR_MIMALLOC=${finalAttrs.mimalloc-src}"
   ];
 
   passthru.tests = {
diff --git a/pkgs/development/lean-modules/Cli/default.nix b/pkgs/development/lean-modules/Cli/default.nix
index d5bef89381c4..6c4870e4c44a 100644
--- a/pkgs/development/lean-modules/Cli/default.nix
+++ b/pkgs/development/lean-modules/Cli/default.nix
@@ -7,13 +7,13 @@
 buildLakePackage (finalAttrs: {
   pname = "lean4-cli";
   # nixpkgs-update: no auto update
-  version = "4.30.0";
+  version = "4.33.0";
 
   src = fetchFromGitHub {
     owner = "leanprover";
     repo = "lean4-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-oMaqHvWlEfk1601JfNKPvkGIWgMW6tiF7Mej7g63vh0=";
+    hash = "sha256-PVR9oekcGtx39GPyjN0sLHHAeeWpPGciOLzKNX5DelY=";
   };
 
   leanPackageName = "Cli";
diff --git a/pkgs/development/lean-modules/LeanSearchClient/default.nix b/pkgs/development/lean-modules/LeanSearchClient/default.nix
index ad9267133806..81d3d4e2d8c4 100644
--- a/pkgs/development/lean-modules/LeanSearchClient/default.nix
+++ b/pkgs/development/lean-modules/LeanSearchClient/default.nix
@@ -7,13 +7,13 @@
 buildLakePackage {
   pname = "lean4-LeanSearchClient";
   # nixpkgs-update: no auto update
-  version = "4.12.0-unstable-2026-02-12";
+  version = "4.33.0-unstable-2026-08-10";
 
   src = fetchFromGitHub {
     owner = "leanprover-community";
     repo = "LeanSearchClient";
-    rev = "c5d5b8fe6e5158def25cd28eb94e4141ad97c843";
-    hash = "sha256-L2aAwn3OeRLVt/VccLdBS0ogqmIIKAwnz94PpAOhaRc=";
+    rev = "5f4d51b81cbd3f6b32b156bfad9056621a040404";
+    hash = "sha256-3/60K6ADnAhI0RxnCZSKQKLiaByTI/cV3lUbJND7noE=";
   };
 
   leanPackageName = "LeanSearchClient";
diff --git a/pkgs/development/lean-modules/Qq/default.nix b/pkgs/development/lean-modules/Qq/default.nix
index dd89f7baa317..b5fc63020a7b 100644
--- a/pkgs/development/lean-modules/Qq/default.nix
+++ b/pkgs/development/lean-modules/Qq/default.nix
@@ -7,13 +7,13 @@
 buildLakePackage {
   pname = "lean4-Qq";
   # nixpkgs-update: no auto update
-  version = "4.30.0";
+  version = "4.33.0-unstable-2026-08-10";
 
   src = fetchFromGitHub {
     owner = "leanprover-community";
     repo = "quote4";
-    tag = "v4.30.0";
-    hash = "sha256-jVsRw/R7D7HmsE7vQvVeDXcnVerlcDBOrhf9FJJiXkY=";
+    rev = "92c15be17b7caf78c2ad767ec40f89052d908d81";
+    hash = "sha256-gQ//zSdkl+70c3KI7gbXJjupxMXgL0GKkxg8llTV+c8=";
   };
 
   leanPackageName = "Qq";
diff --git a/pkgs/development/lean-modules/aesop/default.nix b/pkgs/development/lean-modules/aesop/default.nix
index f5c6393b3859..a172c6bc7c26 100644
--- a/pkgs/development/lean-modules/aesop/default.nix
+++ b/pkgs/development/lean-modules/aesop/default.nix
@@ -8,13 +8,13 @@
 buildLakePackage {
   pname = "lean4-aesop";
   # nixpkgs-update: no auto update
-  version = "4.30.0";
+  version = "4.33.0-unstable-2026-08-10";
 
   src = fetchFromGitHub {
     owner = "leanprover-community";
     repo = "aesop";
-    tag = "v4.30.0";
-    hash = "sha256-7PhQVMdiYImuzRYdf0Kgw3JYS4nBLfILXxyhFH8Zag0=";
+    rev = "3448c0bcc5ce01b2d1546e483ec3620e32df3d0e";
+    hash = "sha256-YUSi36vqNdVrRw1u41ZJUE6XrDhsjQe45AStNKjCmbY=";
   };
 
   leanPackageName = "aesop";
diff --git a/pkgs/development/lean-modules/batteries/default.nix b/pkgs/development/lean-modules/batteries/default.nix
index 5ac5ffadc806..b0cce08f4736 100644
--- a/pkgs/development/lean-modules/batteries/default.nix
+++ b/pkgs/development/lean-modules/batteries/default.nix
@@ -7,13 +7,13 @@
 buildLakePackage {
   pname = "lean4-batteries";
   # nixpkgs-update: no auto update
-  version = "4.30.0-unstable-2026-05-26";
+  version = "4.33.0-unstable-2026-08-10";
 
   src = fetchFromGitHub {
     owner = "leanprover-community";
     repo = "batteries";
-    rev = "32dc18cde3684679f3c003de608743b57498c56f";
-    hash = "sha256-OOcKCQEgnn9zkkwjHOovMb/IprNomTDufLOfEXs7hFU=";
+    rev = "4488d40d070b9700d4d5a6aa342f0d40c31b2a2d";
+    hash = "sha256-71DddBZmdR4wIdeSm9obApnqp0FgDPhqDsC3x/n9bVs=";
   };
 
   leanPackageName = "batteries";
diff --git a/pkgs/development/lean-modules/importGraph/default.nix b/pkgs/development/lean-modules/importGraph/default.nix
index bda81c7ed521..89a4b372c36f 100644
--- a/pkgs/development/lean-modules/importGraph/default.nix
+++ b/pkgs/development/lean-modules/importGraph/default.nix
@@ -8,13 +8,13 @@
 buildLakePackage {
   pname = "lean4-importGraph";
   # nixpkgs-update: no auto update
-  version = "4.30.0-unstable-2026-05-26";
+  version = "4.33.0-unstable-2026-08-10";
 
   src = fetchFromGitHub {
     owner = "leanprover-community";
     repo = "import-graph";
-    rev = "515cf9d0c00ece5e661f6de4326a53dedc1e8ea1";
-    hash = "sha256-V3bGQxTNs2G4MqaVxRb6WED1a7VaHfEo1HgBNqPipz8=";
+    rev = "16f02aa7642864af59f1ff0e384a015994db9118";
+    hash = "sha256-3rjLQXQX0mlAbr68zGC4pL9mrqJ7GFVaeJ8HJ2oM3pE=";
   };
 
   leanPackageName = "importGraph";
diff --git a/pkgs/development/lean-modules/lean4/default.nix b/pkgs/development/lean-modules/lean4/default.nix
index 3f62f6151b8f..6a58e5f02800 100644
--- a/pkgs/development/lean-modules/lean4/default.nix
+++ b/pkgs/development/lean-modules/lean4/default.nix
@@ -6,11 +6,13 @@
   cmake,
   cctools,
   fetchFromGitHub,
+  fetchpatch,
   git,
   gmp,
   cadical,
   cadical' ? cadical.override { version = "2.1.3"; },
   leangz,
+  openssl,
   pkg-config,
   libuv,
   perl,
@@ -22,7 +24,7 @@
 let
   lean4 = stdenv.mkDerivation (finalAttrs: {
     pname = "lean4";
-    version = "4.30.0";
+    version = "4.33.0";
 
     mimalloc-src = fetchFromGitHub {
       owner = "microsoft";
@@ -35,9 +37,49 @@ let
       owner = "leanprover";
       repo = "lean4";
       tag = "v${finalAttrs.version}";
-      hash = "sha256-YTsfIppd6km7wOjAxRH5KMPsW++ztFDCJT2up72J86Q=";
+      hash = "sha256-avTsPLjouuxejTb1kVqbNbhI9CKZuqhGINAy3TaRNcE=";
     };
 
+    patches = [
+      # `lean_alloc_small_object` handles sizes up to 4096, but passes them to `mi_malloc_small`,
+      # which is only valid up to `MI_SMALL_SIZE_MAX` (1024), corrupting the heap and making `lean`
+      # segfault at random (e.g. while building mathlib):
+      # https://github.com/leanprover/lean4/issues/14148
+      # Fixed upstream in https://github.com/leanprover/lean4/pull/7786, after the 4.33.0 cut.
+      (fetchpatch {
+        name = "mi_malloc_small-size-overflow.patch";
+        url = "https://github.com/leanprover/lean4/commit/171f24d1c7ca8a24ce8a7b305330c33ead7a08df.patch";
+        excludes = [ "CMakeLists.txt" ];
+        hash = "sha256-KcXtyogTUE6ri+Scdxkw1Zv/XnWZcMGutUpwCvR1EmM=";
+      })
+      # `ST.Ref.swap` racing against `ST.Ref.get` decrements the wrong object, freeing it while it
+      # is still referenced. Same symptom as above, but only under heavy parallelism:
+      # https://github.com/leanprover/lean4/issues/14584
+      (fetchpatch {
+        name = "st-ref-swap-cas.patch";
+        url = "https://github.com/leanprover/lean4/commit/8f0ceabca35e829d3be972645b6b29d4ddfb4ee8.patch";
+        hash = "sha256-P8o1IV4x8v3DzNl5SX/XFbdlsdb5YiI5YTH2UeWCutk=";
+      })
+    ]
+    # The prebuilt bootstrap compiler in `stage0` carries its own copy of the runtime, and hits both
+    # bugs above while building stage1, so it needs them too.
+    ++ [
+      (fetchpatch {
+        name = "mi_malloc_small-size-overflow-stage0.patch";
+        url = "https://github.com/leanprover/lean4/commit/171f24d1c7ca8a24ce8a7b305330c33ead7a08df.patch";
+        relative = "src";
+        extraPrefix = "stage0/src/";
+        hash = "sha256-/jxBVn6i59aDCvJWDqzu3OHxcOkDIka/FPhzvRGY/IU=";
+      })
+      (fetchpatch {
+        name = "st-ref-swap-cas-stage0.patch";
+        url = "https://github.com/leanprover/lean4/commit/8f0ceabca35e829d3be972645b6b29d4ddfb4ee8.patch";
+        relative = "src";
+        extraPrefix = "stage0/src/";
+        hash = "sha256-oivqD35FwPokjDt7tZ3Id8z8sEGYA49CzEGcwb9fAJ0=";
+      })
+    ];
+
     # Vendor mimalloc. Upstream has since partially adopted FetchContent:
     # https://github.com/leanprover/lean4/commit/a145b9c11a0fe38fd4c921024a7376c99cc34bd2
     #
@@ -48,15 +90,6 @@ let
         pattern = "\${LEAN_BINARY_DIR}/../mimalloc/src/mimalloc";
       in
       ''
-        substituteInPlace src/CMakeLists.txt \
-          --replace-fail 'set(GIT_SHA1 "")' 'set(GIT_SHA1 "${finalAttrs.src.tag}")'
-
-        rm -rf src/lake/examples/git/
-
-        substituteInPlace CMakeLists.txt \
-          --replace-fail 'GIT_REPOSITORY https://github.com/microsoft/mimalloc' \
-                         'SOURCE_DIR "${finalAttrs.mimalloc-src}"' \
-          --replace-fail 'GIT_TAG ${finalAttrs.mimalloc-src.tag}' ""
         for file in stage0/src/CMakeLists.txt stage0/src/runtime/CMakeLists.txt src/CMakeLists.txt src/runtime/CMakeLists.txt; do
           substituteInPlace "$file" \
             --replace-fail '${pattern}' '${finalAttrs.mimalloc-src}'
@@ -83,6 +116,7 @@ let
       gmp
       libuv
       cadical'
+      openssl
     ];
 
     nativeCheckInputs = [
@@ -96,6 +130,7 @@ let
       "-DINSTALL_CADICAL=OFF"
       "-DINSTALL_LEANTAR=OFF"
       "-DUSE_MIMALLOC=ON"
+      "-DFETCHCONTENT_SOURCE_DIR_MIMALLOC=${finalAttrs.mimalloc-src}"
     ];
 
     passthru.tests = {
diff --git a/pkgs/development/lean-modules/mathlib/default.nix b/pkgs/development/lean-modules/mathlib/default.nix
index eda7d235adba..43bbe3ced30f 100644
--- a/pkgs/development/lean-modules/mathlib/default.nix
+++ b/pkgs/development/lean-modules/mathlib/default.nix
@@ -21,13 +21,13 @@ let
   mathlib__archive = buildLakePackage (finalAttrs: {
     pname = "lean4-mathlib";
     # nixpkgs-update: no auto update
-    version = "4.30.0";
+    version = "4.33.0";
 
     src = fetchFromGitHub {
       owner = "leanprover-community";
       repo = "mathlib4";
       tag = "v${finalAttrs.version}";
-      hash = "sha256-RxOxdUiVUAxUbfVhxlkjmPX1V64EtmIIn1eW75TiJWA=";
+      hash = "sha256-uFDwCRclUvvW1wueByz+QsXytB6UVg1Itponj4tg66M=";
     };
 
     leanPackageName = "mathlib";
diff --git a/pkgs/development/lean-modules/plausible/default.nix b/pkgs/development/lean-modules/plausible/default.nix
index 34cf8fe6cb29..3b5f87202977 100644
--- a/pkgs/development/lean-modules/plausible/default.nix
+++ b/pkgs/development/lean-modules/plausible/default.nix
@@ -7,13 +7,13 @@
 buildLakePackage {
   pname = "lean4-plausible";
   # nixpkgs-update: no auto update
-  version = "4.30.0-unstable-2026-05-26";
+  version = "4.33.0-unstable-2026-08-10";
 
   src = fetchFromGitHub {
     owner = "leanprover-community";
     repo = "plausible";
-    rev = "a456461b368b71d2accd95234832cd9c174b5437";
-    hash = "sha256-DSaS0W2cfCUh2N+7WyiM7aUv3trtRNON0PzCgCW2SKY=";
+    rev = "b7eb3304aeae834b12dda98993a37f6a41f6f0bb";
+    hash = "sha256-BE/kaFjz8mdUFodEQo35jgCjEoZPD6ipdJqAm5v/VBo=";
   };
 
   leanPackageName = "plausible";
diff --git a/pkgs/development/lean-modules/proofwidgets/default.nix b/pkgs/development/lean-modules/proofwidgets/default.nix
index e0df936ad74c..106929118021 100644
--- a/pkgs/development/lean-modules/proofwidgets/default.nix
+++ b/pkgs/development/lean-modules/proofwidgets/default.nix
@@ -10,13 +10,13 @@
 buildLakePackage (finalAttrs: {
   pname = "lean4-proofwidgets";
   # nixpkgs-update: no auto update
-  version = "0.0.99";
+  version = "0.0.108-unstable-2026-08-10";
 
   src = fetchFromGitHub {
     owner = "leanprover-community";
     repo = "ProofWidgets4";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-kGoEkKGrucNUWFYkHW2LsS1gI4C0J8bAHQL2MiE4Pzc=";
+    rev = "4be2e3d5087eeb272cf5a8853b8f9dd025ef5957";
+    hash = "sha256-qbwEVOe57jNl9qulSi0tt9snSZbqVBLoeVsTXG2IvFs=";
   };
 
   leanPackageName = "proofwidgets";
@@ -32,7 +32,7 @@ buildLakePackage (finalAttrs: {
     name = "lean4-proofwidgets-npm-deps";
     src = finalAttrs.src;
     sourceRoot = "source/widget";
-    hash = "sha256-ssWSr2qfsIbX25DidiVPm0tsLGjrhQhQ6YKPL0rfc1k=";
+    hash = "sha256-z3LCBPmowLlkn5w/z72J1l8WnY60F8I7r48HMM/Lnns=";
   };
   npmRoot = "widget";
 
