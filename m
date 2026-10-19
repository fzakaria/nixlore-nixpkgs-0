From: "Sergei Zimmerman" <sergei@zimmerman.foo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] nixVersions: clean up dead conditionals on old versions
Date: Mon, 19 Oct 2026 21:16:54 +0000
Message-ID: <576127.patch.410f5c0f47a0@nixpkgs.nixlore.dev>
In-Reply-To: <576127@nixpkgs.nixlore.dev>
References: <576127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576127/commits/410f5c0f47a01d9d3587f5f3bffff91aea52a65b
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All of those conditionals are gated on old nix versions which have
been removed.

Co-authored-by: Yifei Sun <ysun@hey.com>
---
 .../package-management/nix/dependencies.nix   | 16 ----------
 .../nix/modular/doc/manual/package.nix        |  4 ---
 .../nix/modular/packaging/components.nix      |  4 +--
 .../nix/modular/packaging/everything.nix      | 12 ++-----
 .../modular/src/libfetchers-tests/package.nix |  6 +---
 .../nix/modular/src/libflake-c/package.nix    |  4 ---
 .../nix/modular/src/libmain/package.nix       | 15 ++++-----
 .../src/libstore-test-support/package.nix     |  4 +--
 .../modular/src/libstore-tests/package.nix    | 11 ++-----
 .../nix/modular/src/libstore/package.nix      | 31 ++++++++++---------
 .../nix/modular/src/libutil/package.nix       |  2 +-
 11 files changed, 32 insertions(+), 77 deletions(-)

diff --git a/pkgs/tools/package-management/nix/dependencies.nix b/pkgs/tools/package-management/nix/dependencies.nix
index 72a26aa27242..4bd41e3618c2 100644
--- a/pkgs/tools/package-management/nix/dependencies.nix
+++ b/pkgs/tools/package-management/nix/dependencies.nix
@@ -1,7 +1,6 @@
 regular@{
   lib,
   boehmgc,
-  aws-sdk-cpp,
   fetchFromGitHub,
   pkgs,
 }:
@@ -20,21 +19,6 @@ regular@{
       initialMarkStackSize = 1048576;
     };
 
-    aws-sdk-cpp = regular.aws-sdk-cpp.override {
-      # Nix only needs these AWS APIs.
-      apis = [
-        "identity-management"
-        "s3"
-        "transfer"
-      ];
-
-      # Don't use AWS' custom memory management.
-      customMemoryManagement = false;
-
-      # only a stripped down version is built which takes a lot less resources to build
-      requiredSystemFeatures = [ ];
-    };
-
     # https://github.com/NixOS/nix/issues/16180
     boost = pkgs.boost189;
   };
diff --git a/pkgs/tools/package-management/nix/modular/doc/manual/package.nix b/pkgs/tools/package-management/nix/modular/doc/manual/package.nix
index 886911137bc8..85582ae771f8 100644
--- a/pkgs/tools/package-management/nix/modular/doc/manual/package.nix
+++ b/pkgs/tools/package-management/nix/modular/doc/manual/package.nix
@@ -37,11 +37,7 @@ mkMesonDerivation (finalAttrs: {
     jq
     python3
     rsync
-  ]
-  ++ lib.optionals (lib.versionAtLeast (lib.versions.majorMinor version) "2.33") [
     json-schema-for-humans
-  ]
-  ++ [
     nix-cli
   ];
 
diff --git a/pkgs/tools/package-management/nix/modular/packaging/components.nix b/pkgs/tools/package-management/nix/modular/packaging/components.nix
index 7b65d51ff424..d0187d321c42 100644
--- a/pkgs/tools/package-management/nix/modular/packaging/components.nix
+++ b/pkgs/tools/package-management/nix/modular/packaging/components.nix
@@ -227,8 +227,6 @@ let
       }
     );
 
-  whenAtLeast = v: thing: if lib.versionAtLeast version v then thing else null;
-
 in
 
 # This becomes the pkgs.nixComponents attribute set
@@ -394,7 +392,7 @@ in
   nix-cmd-c = callPackage ../src/libcmd-c/package.nix { };
 
   nix-cli = callPackage ../src/nix/package.nix { };
-  ${whenAtLeast "2.34pre" "nix-nswrapper"} = callPackage ../src/nswrapper/package.nix { };
+  nix-nswrapper = callPackage ../src/nswrapper/package.nix { };
 
   nix-functional-tests = callPackage ../tests/functional/package.nix { };
 
diff --git a/pkgs/tools/package-management/nix/modular/packaging/everything.nix b/pkgs/tools/package-management/nix/modular/packaging/everything.nix
index a552130d3501..f62f7e860822 100644
--- a/pkgs/tools/package-management/nix/modular/packaging/everything.nix
+++ b/pkgs/tools/package-management/nix/modular/packaging/everything.nix
@@ -58,6 +58,7 @@ let
       nix-store
       nix-store-c
       nix-fetchers
+      nix-fetchers-c
       nix-expr
       nix-expr-c
       nix-flake
@@ -67,11 +68,6 @@ let
       nix-cmd
       ;
   }
-  // lib.optionalAttrs (lib.versionAtLeast version "2.29pre") {
-    inherit
-      nix-fetchers-c
-      ;
-  }
   //
     lib.optionalAttrs
       (
@@ -189,7 +185,7 @@ stdenv.mkDerivation (finalAttrs: {
       ln -sT ${nix-manual} $doc
       ln -sT ${nix-manual.man} $man
     ''
-    + lib.optionalString (stdenv.hostPlatform.isLinux && lib.versionAtLeast version "2.34pre") ''
+    + lib.optionalString stdenv.hostPlatform.isLinux ''
       lndir ${nix-nswrapper} $out
     '';
 
@@ -258,11 +254,7 @@ stdenv.mkDerivation (finalAttrs: {
       "nix-expr"
       "nix-expr-c"
       "nix-fetchers"
-    ]
-    ++ lib.optionals (lib.versionAtLeast version "2.29pre") [
       "nix-fetchers-c"
-    ]
-    ++ [
       "nix-flake"
       "nix-flake-c"
       "nix-main"
diff --git a/pkgs/tools/package-management/nix/modular/src/libfetchers-tests/package.nix b/pkgs/tools/package-management/nix/modular/src/libfetchers-tests/package.nix
index 87407e9579d0..fee7cabf0c5a 100644
--- a/pkgs/tools/package-management/nix/modular/src/libfetchers-tests/package.nix
+++ b/pkgs/tools/package-management/nix/modular/src/libfetchers-tests/package.nix
@@ -29,13 +29,9 @@ mkMesonExecutable (finalAttrs: {
   buildInputs = [
     nix-fetchers
     nix-store-test-support
+    nix-fetchers-c
     rapidcheck
     gtest
-  ]
-  ++ lib.optionals (lib.versionAtLeast version "2.29pre") [
-    nix-fetchers-c
-  ]
-  ++ lib.optionals (lib.versionAtLeast version "2.27") [
     libgit2
   ];
 
diff --git a/pkgs/tools/package-management/nix/modular/src/libflake-c/package.nix b/pkgs/tools/package-management/nix/modular/src/libflake-c/package.nix
index b2249d30b4b1..a61e83cf63bc 100644
--- a/pkgs/tools/package-management/nix/modular/src/libflake-c/package.nix
+++ b/pkgs/tools/package-management/nix/modular/src/libflake-c/package.nix
@@ -22,11 +22,7 @@ mkMesonLibrary (finalAttrs: {
   propagatedBuildInputs = [
     nix-expr-c
     nix-store-c
-  ]
-  ++ lib.optionals (lib.versionAtLeast version "2.29pre") [
     nix-fetchers-c
-  ]
-  ++ [
     nix-flake
   ];
 
diff --git a/pkgs/tools/package-management/nix/modular/src/libmain/package.nix b/pkgs/tools/package-management/nix/modular/src/libmain/package.nix
index 08b6d4e1e400..47a3eb7d15f8 100644
--- a/pkgs/tools/package-management/nix/modular/src/libmain/package.nix
+++ b/pkgs/tools/package-management/nix/modular/src/libmain/package.nix
@@ -19,15 +19,12 @@ mkMesonLibrary (finalAttrs: {
 
   workDir = ./.;
 
-  propagatedBuildInputs =
-    lib.optionals (lib.versionAtLeast version "2.28") [
-      nix-expr
-    ]
-    ++ [
-      nix-util
-      nix-store
-      openssl
-    ];
+  propagatedBuildInputs = [
+    nix-expr
+    nix-util
+    nix-store
+    openssl
+  ];
 
   meta = {
     platforms = lib.platforms.unix ++ lib.platforms.windows;
diff --git a/pkgs/tools/package-management/nix/modular/src/libstore-test-support/package.nix b/pkgs/tools/package-management/nix/modular/src/libstore-test-support/package.nix
index ba6498582e73..35f36ad4c2c3 100644
--- a/pkgs/tools/package-management/nix/modular/src/libstore-test-support/package.nix
+++ b/pkgs/tools/package-management/nix/modular/src/libstore-test-support/package.nix
@@ -26,8 +26,8 @@ mkMesonLibrary (finalAttrs: {
     nix-store
     nix-store-c
     rapidcheck
-  ]
-  ++ lib.optional (lib.versionAtLeast version "2.34pre") gtest;
+    gtest
+  ];
 
   mesonFlags = [
   ];
diff --git a/pkgs/tools/package-management/nix/modular/src/libstore-tests/package.nix b/pkgs/tools/package-management/nix/modular/src/libstore-tests/package.nix
index b7eebc6f53ca..b98e257f4e0a 100644
--- a/pkgs/tools/package-management/nix/modular/src/libstore-tests/package.nix
+++ b/pkgs/tools/package-management/nix/modular/src/libstore-tests/package.nix
@@ -41,10 +41,6 @@ mkMesonExecutable (finalAttrs: {
   mesonFlags = [
   ];
 
-  excludedTestPatterns = lib.optionals (lib.versionOlder finalAttrs.version "2.31") [
-    "nix_api_util_context.nix_store_real_path_binary_cache"
-  ];
-
   passthru = {
     tests = {
       run =
@@ -64,14 +60,13 @@ mkMesonExecutable (finalAttrs: {
             meta.broken = !stdenv.hostPlatform.emulatorAvailable buildPackages;
             nativeBuildInputs = [
               writableTmpDirAsHomeHook
-            ]
-            ++ lib.optional (lib.versionAtLeast version "2.34pre") (lib.getBin openssl);
+              (lib.getBin openssl)
+            ];
           }
           ''
             export _NIX_TEST_UNIT_DATA=${data + "/src/libstore-tests/data"}
             export NIX_REMOTE=$HOME/store
-            ${stdenv.hostPlatform.emulator buildPackages} ${lib.getExe finalAttrs.finalPackage} \
-              --gtest_filter=-${lib.concatStringsSep ":" finalAttrs.excludedTestPatterns}
+            ${stdenv.hostPlatform.emulator buildPackages} ${lib.getExe finalAttrs.finalPackage}
             touch $out
           '';
     };
diff --git a/pkgs/tools/package-management/nix/modular/src/libstore/package.nix b/pkgs/tools/package-management/nix/modular/src/libstore/package.nix
index e506383c2a09..91ca3a7510d7 100644
--- a/pkgs/tools/package-management/nix/modular/src/libstore/package.nix
+++ b/pkgs/tools/package-management/nix/modular/src/libstore/package.nix
@@ -11,7 +11,6 @@
   curl,
   cmake,
   aws-c-common,
-  aws-sdk-cpp,
   aws-crt-cpp,
   libseccomp,
   nlohmann_json,
@@ -50,23 +49,27 @@ mkMesonLibrary (finalAttrs: {
   workDir = ./.;
 
   nativeBuildInputs =
-    lib.optional embeddedSandboxShell unixtools.hexdump
-    ++ lib.optional (withAWS && lib.versionAtLeast version "2.34pre") cmake;
+    lib.optionals embeddedSandboxShell [
+      unixtools.hexdump
+    ]
+    ++ lib.optionals withAWS [
+      cmake
+    ];
 
   buildInputs = [
     boost
     curl
     sqlite
   ]
-  ++ lib.optional (
-    lib.versionAtLeast version "2.35pre" && stdenv.hostPlatform.isFreeBSD
-  ) freebsd.libjail
-  ++ lib.optional stdenv.hostPlatform.isLinux libseccomp
-  # There have been issues building these dependencies
-  ++
-    lib.optional withAWS
-      # Nix >=2.33 doesn't depend on aws-sdk-cpp and only requires aws-crt-cpp for authenticated s3:// requests.
-      (if lib.versionAtLeast (lib.versions.majorMinor version) "2.33" then aws-crt-cpp else aws-sdk-cpp);
+  ++ lib.optionals (lib.versionAtLeast version "2.35pre" && stdenv.hostPlatform.isFreeBSD) [
+    freebsd.libjail
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    libseccomp
+  ]
+  ++ lib.optionals withAWS [
+    aws-crt-cpp
+  ];
 
   propagatedBuildInputs = [
     nix-util
@@ -79,10 +82,8 @@ mkMesonLibrary (finalAttrs: {
   mesonFlags = [
     (lib.mesonEnable "seccomp-sandboxing" stdenv.hostPlatform.isLinux)
     (lib.mesonBool "embedded-sandbox-shell" embeddedSandboxShell)
+    (lib.mesonEnable "s3-aws-auth" withAWS)
   ]
-  ++ lib.optional (lib.versionAtLeast (lib.versions.majorMinor version) "2.33") (
-    lib.mesonEnable "s3-aws-auth" withAWS
-  )
   ++ lib.optionals withSandboxShell [
     (lib.mesonOption "sandbox-shell" sandboxShell)
   ];
diff --git a/pkgs/tools/package-management/nix/modular/src/libutil/package.nix b/pkgs/tools/package-management/nix/modular/src/libutil/package.nix
index 3eda8ac3011d..ca72fbb4f231 100644
--- a/pkgs/tools/package-management/nix/modular/src/libutil/package.nix
+++ b/pkgs/tools/package-management/nix/modular/src/libutil/package.nix
@@ -26,8 +26,8 @@ mkMesonLibrary (finalAttrs: {
 
   buildInputs = [
     brotli
+    libblake3
   ]
-  ++ lib.optional (lib.versionAtLeast version "2.27") libblake3
   ++ lib.optional (lib.versionAtLeast version "2.35pre") zstd
   ++ [
     libsodium
