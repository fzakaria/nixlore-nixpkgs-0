From: "Anthony Wang" <a@unnamed.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lean4: 4.30.0 -> 4.31.0
Date: Fri, 03 Jul 2026 06:02:12 +0000
Message-ID: <538035.patch.968ad797d946@nixpkgs.nixlore.dev>
In-Reply-To: <538035@nixpkgs.nixlore.dev>
References: <538035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538035/commits/968ad797d946f7bab08387270a67eb2ea1b0d5d7
X-GitHub-Login: xhalo32
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As https://github.com/leanprover/lean4/pull/13196 has landed upstream,
it appears that we no longer need to patch CMakeLists.txt for
mimalloc.

We also patch ProofWidgets to build all submodules. Without this,
building leanPackages.mathlib fails:

```
✖ [280/8555] Building ProofWidgets.Component.RefreshComponent
error: permission denied (error code: 13)
  file: /nix/store/pc6dfbfi22wm8ijv8lnwidwxcwwn56f6-lean4-proofwidgets-0.0.102-unstable-2026-06-15/.lake/build/ir/ProofWidgets/Component/RefreshComponent.setup.json
```

Co-authored-by: Anthony Wang <a@unnamed.website>
---
 pkgs/by-name/le/lean4/mimalloc.patch            | 17 -----------------
 pkgs/by-name/le/lean4/package.nix               |  9 +++------
 pkgs/development/lean-modules/Cli/default.nix   |  4 ++--
 pkgs/development/lean-modules/Qq/default.nix    |  6 +++---
 pkgs/development/lean-modules/aesop/default.nix |  6 +++---
 .../lean-modules/batteries/default.nix          |  6 +++---
 .../lean-modules/importGraph/default.nix        |  6 +++---
 pkgs/development/lean-modules/lean4/default.nix | 12 +++---------
 .../lean-modules/mathlib/default.nix            |  4 ++--
 .../lean-modules/plausible/default.nix          |  6 +++---
 .../lean-modules/proofwidgets/default.nix       | 12 +++++++++---
 11 files changed, 34 insertions(+), 54 deletions(-)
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
index 8d98ebd2c356..4c85e8a2b996 100644
--- a/pkgs/by-name/le/lean4/package.nix
+++ b/pkgs/by-name/le/lean4/package.nix
@@ -20,7 +20,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "lean4";
-  version = "4.30.0";
+  version = "4.31.0";
 
   # Using a vendored version rather than nixpkgs' version to match the exact version required by
   # Lean.  Apparently, even a slight version change can impact greatly the final performance.
@@ -35,7 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "leanprover";
     repo = "lean4";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-YTsfIppd6km7wOjAxRH5KMPsW++ztFDCJT2up72J86Q=";
+    hash = "sha256-up4Juc/IyMuggGLMSDgwYEOoMk/K5U8NI0jzeAKqhO0=";
   };
 
   postPatch =
@@ -51,8 +51,6 @@ stdenv.mkDerivation (finalAttrs: {
       rm -rf src/lake/examples/git/
     ''
     + (lib.optionalString enableMimalloc ''
-      substituteInPlace CMakeLists.txt \
-        --replace-fail 'MIMALLOC-SRC' '${finalAttrs.mimalloc-src}'
       for file in stage0/src/CMakeLists.txt stage0/src/runtime/CMakeLists.txt src/CMakeLists.txt src/runtime/CMakeLists.txt; do
         substituteInPlace "$file" \
           --replace-fail '${pattern}' '${finalAttrs.mimalloc-src}'
@@ -87,13 +85,12 @@ stdenv.mkDerivation (finalAttrs: {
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
index d5bef89381c4..030e17b6ad8a 100644
--- a/pkgs/development/lean-modules/Cli/default.nix
+++ b/pkgs/development/lean-modules/Cli/default.nix
@@ -7,13 +7,13 @@
 buildLakePackage (finalAttrs: {
   pname = "lean4-cli";
   # nixpkgs-update: no auto update
-  version = "4.30.0";
+  version = "4.31.0";
 
   src = fetchFromGitHub {
     owner = "leanprover";
     repo = "lean4-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-oMaqHvWlEfk1601JfNKPvkGIWgMW6tiF7Mej7g63vh0=";
+    hash = "sha256-0yBEdleX+alK+V28gKahvejUYjWjUDRKLo5tAVjXRUg=";
   };
 
   leanPackageName = "Cli";
diff --git a/pkgs/development/lean-modules/Qq/default.nix b/pkgs/development/lean-modules/Qq/default.nix
index dd89f7baa317..27e381072a90 100644
--- a/pkgs/development/lean-modules/Qq/default.nix
+++ b/pkgs/development/lean-modules/Qq/default.nix
@@ -7,13 +7,13 @@
 buildLakePackage {
   pname = "lean4-Qq";
   # nixpkgs-update: no auto update
-  version = "4.30.0";
+  version = "4.31.0-unstable-2026-06-15";
 
   src = fetchFromGitHub {
     owner = "leanprover-community";
     repo = "quote4";
-    tag = "v4.30.0";
-    hash = "sha256-jVsRw/R7D7HmsE7vQvVeDXcnVerlcDBOrhf9FJJiXkY=";
+    rev = "f46324995fca5f0483b742e4eb4daec7f4ee50d2";
+    hash = "sha256-WUxmVOyKclhASP+galjYy2y/lYJbTizTKuRhDV6oPFs=";
   };
 
   leanPackageName = "Qq";
diff --git a/pkgs/development/lean-modules/aesop/default.nix b/pkgs/development/lean-modules/aesop/default.nix
index f5c6393b3859..500f004d9129 100644
--- a/pkgs/development/lean-modules/aesop/default.nix
+++ b/pkgs/development/lean-modules/aesop/default.nix
@@ -8,13 +8,13 @@
 buildLakePackage {
   pname = "lean4-aesop";
   # nixpkgs-update: no auto update
-  version = "4.30.0";
+  version = "4.31.0-unstable-2026-06-15";
 
   src = fetchFromGitHub {
     owner = "leanprover-community";
     repo = "aesop";
-    tag = "v4.30.0";
-    hash = "sha256-7PhQVMdiYImuzRYdf0Kgw3JYS4nBLfILXxyhFH8Zag0=";
+    rev = "e3cb2f741431ce31bf73549fb52316a57368b06f";
+    hash = "sha256-g/dxj2uPYoZBxoR9fH0Hco8V0fF5gLJoxD9lt1YUE/Q=";
   };
 
   leanPackageName = "aesop";
diff --git a/pkgs/development/lean-modules/batteries/default.nix b/pkgs/development/lean-modules/batteries/default.nix
index 5ac5ffadc806..7ad960425a1a 100644
--- a/pkgs/development/lean-modules/batteries/default.nix
+++ b/pkgs/development/lean-modules/batteries/default.nix
@@ -7,13 +7,13 @@
 buildLakePackage {
   pname = "lean4-batteries";
   # nixpkgs-update: no auto update
-  version = "4.30.0-unstable-2026-05-26";
+  version = "4.31.0-unstable-2026-06-15";
 
   src = fetchFromGitHub {
     owner = "leanprover-community";
     repo = "batteries";
-    rev = "32dc18cde3684679f3c003de608743b57498c56f";
-    hash = "sha256-OOcKCQEgnn9zkkwjHOovMb/IprNomTDufLOfEXs7hFU=";
+    rev = "fa08db58b30eb033edcdab331bba000827f9f785";
+    hash = "sha256-htlU9MGOgcT6vhBtH6HCuLBjf5LVAUQ3mBpUYujYKkc=";
   };
 
   leanPackageName = "batteries";
diff --git a/pkgs/development/lean-modules/importGraph/default.nix b/pkgs/development/lean-modules/importGraph/default.nix
index bda81c7ed521..e4b4b7a89227 100644
--- a/pkgs/development/lean-modules/importGraph/default.nix
+++ b/pkgs/development/lean-modules/importGraph/default.nix
@@ -8,13 +8,13 @@
 buildLakePackage {
   pname = "lean4-importGraph";
   # nixpkgs-update: no auto update
-  version = "4.30.0-unstable-2026-05-26";
+  version = "4.31.0-unstable-2026-06-15";
 
   src = fetchFromGitHub {
     owner = "leanprover-community";
     repo = "import-graph";
-    rev = "515cf9d0c00ece5e661f6de4326a53dedc1e8ea1";
-    hash = "sha256-V3bGQxTNs2G4MqaVxRb6WED1a7VaHfEo1HgBNqPipz8=";
+    rev = "5c7542ed018c78194f1e2b903eaf6a792b74c03d";
+    hash = "sha256-waPk0erYC5b2JvS/Qy1NmI4iEa+LBzybW4VJYdDLGmU=";
   };
 
   leanPackageName = "importGraph";
diff --git a/pkgs/development/lean-modules/lean4/default.nix b/pkgs/development/lean-modules/lean4/default.nix
index 3f62f6151b8f..719561dd99ca 100644
--- a/pkgs/development/lean-modules/lean4/default.nix
+++ b/pkgs/development/lean-modules/lean4/default.nix
@@ -22,7 +22,7 @@
 let
   lean4 = stdenv.mkDerivation (finalAttrs: {
     pname = "lean4";
-    version = "4.30.0";
+    version = "4.31.0";
 
     mimalloc-src = fetchFromGitHub {
       owner = "microsoft";
@@ -35,12 +35,9 @@ let
       owner = "leanprover";
       repo = "lean4";
       tag = "v${finalAttrs.version}";
-      hash = "sha256-YTsfIppd6km7wOjAxRH5KMPsW++ztFDCJT2up72J86Q=";
+      hash = "sha256-up4Juc/IyMuggGLMSDgwYEOoMk/K5U8NI0jzeAKqhO0=";
     };
 
-    # Vendor mimalloc. Upstream has since partially adopted FetchContent:
-    # https://github.com/leanprover/lean4/commit/a145b9c11a0fe38fd4c921024a7376c99cc34bd2
-    #
     # Dynamically adjust the source tree to maintain a healthy boundary
     # with Nix and avoid overstepping on its jurisdiction over cache coherence.
     postPatch =
@@ -53,10 +50,6 @@ let
 
         rm -rf src/lake/examples/git/
 
-        substituteInPlace CMakeLists.txt \
-          --replace-fail 'GIT_REPOSITORY https://github.com/microsoft/mimalloc' \
-                         'SOURCE_DIR "${finalAttrs.mimalloc-src}"' \
-          --replace-fail 'GIT_TAG ${finalAttrs.mimalloc-src.tag}' ""
         for file in stage0/src/CMakeLists.txt stage0/src/runtime/CMakeLists.txt src/CMakeLists.txt src/runtime/CMakeLists.txt; do
           substituteInPlace "$file" \
             --replace-fail '${pattern}' '${finalAttrs.mimalloc-src}'
@@ -96,6 +89,7 @@ let
       "-DINSTALL_CADICAL=OFF"
       "-DINSTALL_LEANTAR=OFF"
       "-DUSE_MIMALLOC=ON"
+      "-DFETCHCONTENT_SOURCE_DIR_MIMALLOC=${finalAttrs.mimalloc-src}"
     ];
 
     passthru.tests = {
diff --git a/pkgs/development/lean-modules/mathlib/default.nix b/pkgs/development/lean-modules/mathlib/default.nix
index 8b76f66964c4..559a64039427 100644
--- a/pkgs/development/lean-modules/mathlib/default.nix
+++ b/pkgs/development/lean-modules/mathlib/default.nix
@@ -21,13 +21,13 @@ let
   mathlib__archive = buildLakePackage (finalAttrs: {
     pname = "lean4-mathlib";
     # nixpkgs-update: no auto update
-    version = "4.30.0";
+    version = "4.31.0";
 
     src = fetchFromGitHub {
       owner = "leanprover-community";
       repo = "mathlib4";
       tag = "v${finalAttrs.version}";
-      hash = "sha256-RxOxdUiVUAxUbfVhxlkjmPX1V64EtmIIn1eW75TiJWA=";
+      hash = "sha256-0eBeRdZCK/mxbuzmZqb8+3ssCuykGbGrDWWwD3ItVto=";
     };
 
     leanPackageName = "mathlib";
diff --git a/pkgs/development/lean-modules/plausible/default.nix b/pkgs/development/lean-modules/plausible/default.nix
index 34cf8fe6cb29..2bab32332679 100644
--- a/pkgs/development/lean-modules/plausible/default.nix
+++ b/pkgs/development/lean-modules/plausible/default.nix
@@ -7,13 +7,13 @@
 buildLakePackage {
   pname = "lean4-plausible";
   # nixpkgs-update: no auto update
-  version = "4.30.0-unstable-2026-05-26";
+  version = "4.31.0-unstable-2026-06-15";
 
   src = fetchFromGitHub {
     owner = "leanprover-community";
     repo = "plausible";
-    rev = "a456461b368b71d2accd95234832cd9c174b5437";
-    hash = "sha256-DSaS0W2cfCUh2N+7WyiM7aUv3trtRNON0PzCgCW2SKY=";
+    rev = "63045536fe95024e6c18fc7b48e03f506701c5bc";
+    hash = "sha256-jajg1nEPO0OaiTNYoR31302YKdD1E2Y+ZmyohmKaAHI=";
   };
 
   leanPackageName = "plausible";
diff --git a/pkgs/development/lean-modules/proofwidgets/default.nix b/pkgs/development/lean-modules/proofwidgets/default.nix
index e0df936ad74c..a0ff91ebe43b 100644
--- a/pkgs/development/lean-modules/proofwidgets/default.nix
+++ b/pkgs/development/lean-modules/proofwidgets/default.nix
@@ -10,13 +10,13 @@
 buildLakePackage (finalAttrs: {
   pname = "lean4-proofwidgets";
   # nixpkgs-update: no auto update
-  version = "0.0.99";
+  version = "0.0.102-unstable-2026-06-15";
 
   src = fetchFromGitHub {
     owner = "leanprover-community";
     repo = "ProofWidgets4";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-kGoEkKGrucNUWFYkHW2LsS1gI4C0J8bAHQL2MiE4Pzc=";
+    rev = "24b0d9dc081c5423f8eec7e866c441e5184f29d9";
+    hash = "sha256-2maEePJiEbN4S+IQb10ahm6E6mzYrUBzOe2KQHhSgFw=";
   };
 
   leanPackageName = "proofwidgets";
@@ -36,6 +36,12 @@ buildLakePackage (finalAttrs: {
   };
   npmRoot = "widget";
 
+  postPatch = ''
+    substituteInPlace lakefile.lean \
+      --replace-fail 'lean_lib ProofWidgets where' 'lean_lib ProofWidgets where
+      globs := #[.submodules `ProofWidgets]'
+  '';
+
   postConfigure = ''
     local realNpm
     realNpm="$(type -P npm)"
