From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixVersions.git: 2.35pre20260407 -> 2.35pre20260503
Date: Mon, 04 May 2026 06:24:28 +0000
Message-ID: <516346.patch.b39581da47e3@nixpkgs.nixlore.dev>
In-Reply-To: <516346@nixpkgs.nixlore.dev>
References: <516346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516346/commits/b39581da47e38c7683de7f12bbac887ecc3d7214
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/nix/default.nix |  6 +++---
 .../nix/modular/packaging/components.nix      |  3 ++-
 .../nix/modular/packaging/everything.nix      | 13 ++++++++++--
 .../nix/modular/src/libexpr/package.nix       |  4 +++-
 .../nix/modular/src/libstore/package.nix      | 20 +++++++++++++++++--
 .../nix/modular/src/libutil-tests/package.nix |  4 +++-
 .../nix/modular/src/libutil/package.nix       |  2 ++
 7 files changed, 42 insertions(+), 10 deletions(-)

diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index de0556356e53..7a781e8d0688 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -213,14 +213,14 @@ lib.makeExtensible (
 
       nixComponents_git =
         (nixDependencies.callPackage ./modular/packages.nix rec {
-          version = "2.35pre20260407_${lib.substring 0 8 src.rev}";
+          version = "2.35pre20260503_${lib.substring 0 8 src.rev}";
           inherit teams;
           otherSplices = generateSplicesForNixComponents "nixComponents_git";
           src = fetchFromGitHub {
             owner = "NixOS";
             repo = "nix";
-            rev = "a37db9d249afd61a81ae26368696f60e065d6f61";
-            hash = "sha256-RpfExg4DcWZ/SanVuwVbdijqPylsjvtMrHTQHemE+t8=";
+            rev = "61024d0855f397d80a2c8c554188fd3bd9b171a2";
+            hash = "sha256-Bu0+ILJVOfrblVrgQGYSDJTpjPwsciQ80kjm7aPi1lo=";
           };
         }).appendPatches
           patches_common;
diff --git a/pkgs/tools/package-management/nix/modular/packaging/components.nix b/pkgs/tools/package-management/nix/modular/packaging/components.nix
index d17ee0d31a20..4efc2239670c 100644
--- a/pkgs/tools/package-management/nix/modular/packaging/components.nix
+++ b/pkgs/tools/package-management/nix/modular/packaging/components.nix
@@ -380,7 +380,8 @@ in
   nix-internal-api-docs = callPackage ../src/internal-api-docs/package.nix { };
   nix-external-api-docs = callPackage ../src/external-api-docs/package.nix { };
 
-  nix-perl-bindings = callPackage ../src/perl/package.nix { };
+  nix-perl-bindings =
+    if (lib.versionAtLeast version "2.35pre") then null else callPackage ../src/perl/package.nix { };
 
   nix-everything = callPackage ../packaging/everything.nix { } // {
     # Note: no `passthru.overrideAllMesonComponents` etc
diff --git a/pkgs/tools/package-management/nix/modular/packaging/everything.nix b/pkgs/tools/package-management/nix/modular/packaging/everything.nix
index 79cce347cc88..0584cde9b33f 100644
--- a/pkgs/tools/package-management/nix/modular/packaging/everything.nix
+++ b/pkgs/tools/package-management/nix/modular/packaging/everything.nix
@@ -74,7 +74,11 @@ let
   }
   //
     lib.optionalAttrs
-      (!stdenv.hostPlatform.isStatic && stdenv.buildPlatform.canExecute stdenv.hostPlatform)
+      (
+        (lib.versionOlder version "2.35pre")
+        && !stdenv.hostPlatform.isStatic
+        && stdenv.buildPlatform.canExecute stdenv.hostPlatform
+      )
       {
         # Currently fails in static build
         inherit
@@ -147,7 +151,12 @@ stdenv.mkDerivation (finalAttrs: {
     nix-functional-tests
   ]
   ++
-    lib.optionals (!stdenv.hostPlatform.isStatic && stdenv.buildPlatform.canExecute stdenv.hostPlatform)
+    lib.optionals
+      (
+        (lib.versionOlder version "2.35pre")
+        && !stdenv.hostPlatform.isStatic
+        && stdenv.buildPlatform.canExecute stdenv.hostPlatform
+      )
       [
         # Perl currently fails in static build
         # TODO: Split out tests into a separate derivation?
diff --git a/pkgs/tools/package-management/nix/modular/src/libexpr/package.nix b/pkgs/tools/package-management/nix/modular/src/libexpr/package.nix
index 79cb2c93e259..965dffdf109e 100644
--- a/pkgs/tools/package-management/nix/modular/src/libexpr/package.nix
+++ b/pkgs/tools/package-management/nix/modular/src/libexpr/package.nix
@@ -12,6 +12,7 @@
   nix-fetchers,
   boost,
   boehmgc,
+  libcpuid,
   nlohmann_json,
   toml11,
 
@@ -45,7 +46,8 @@ mkMesonLibrary (finalAttrs: {
 
   buildInputs = [
     toml11
-  ];
+  ]
+  ++ lib.optional ((lib.versionAtLeast version "2.35pre") && stdenv.hostPlatform.isx86_64) libcpuid;
 
   propagatedBuildInputs = [
     nix-util
diff --git a/pkgs/tools/package-management/nix/modular/src/libstore/package.nix b/pkgs/tools/package-management/nix/modular/src/libstore/package.nix
index 70cd4ef68356..80f95ea3981d 100644
--- a/pkgs/tools/package-management/nix/modular/src/libstore/package.nix
+++ b/pkgs/tools/package-management/nix/modular/src/libstore/package.nix
@@ -4,6 +4,7 @@
   mkMesonLibrary,
 
   unixtools,
+  freebsd,
 
   nix-util,
   boost,
@@ -17,6 +18,7 @@
   sqlite,
 
   busybox-sandbox-shell ? null,
+  pkgsStatic,
 
   # Configuration Options
 
@@ -24,6 +26,17 @@
 
   embeddedSandboxShell ? stdenv.hostPlatform.isStatic,
 
+  withSandboxShell ?
+    stdenv.hostPlatform.isLinux
+    || (lib.versionAtLeast version "2.35pre" && stdenv.hostPlatform.isFreeBSD),
+  sandboxShell ?
+    if stdenv.hostPlatform.isLinux then
+      "${busybox-sandbox-shell}/bin/busybox"
+    else if stdenv.hostPlatform.isFreeBSD then
+      "${pkgsStatic.bash}/bin/bash"
+    else
+      null,
+
   withAWS ?
     # Default is this way because there have been issues building this dependency
     # TODO: aws-crt-cpp is broken on cygwin, find a good way to check that here
@@ -45,6 +58,9 @@ mkMesonLibrary (finalAttrs: {
     curl
     sqlite
   ]
+  ++ lib.optional (
+    lib.versionAtLeast version "2.35pre" && stdenv.hostPlatform.isFreeBSD
+  ) freebsd.libjail
   ++ lib.optional stdenv.hostPlatform.isLinux libseccomp
   # There have been issues building these dependencies
   ++
@@ -64,8 +80,8 @@ mkMesonLibrary (finalAttrs: {
   ++ lib.optional (lib.versionAtLeast (lib.versions.majorMinor version) "2.33") (
     lib.mesonEnable "s3-aws-auth" withAWS
   )
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
-    (lib.mesonOption "sandbox-shell" "${busybox-sandbox-shell}/bin/busybox")
+  ++ lib.optionals withSandboxShell [
+    (lib.mesonOption "sandbox-shell" sandboxShell)
   ];
 
   meta = {
diff --git a/pkgs/tools/package-management/nix/modular/src/libutil-tests/package.nix b/pkgs/tools/package-management/nix/modular/src/libutil-tests/package.nix
index 33880fc37e4f..45f38c758bb0 100644
--- a/pkgs/tools/package-management/nix/modular/src/libutil-tests/package.nix
+++ b/pkgs/tools/package-management/nix/modular/src/libutil-tests/package.nix
@@ -10,6 +10,7 @@
 
   rapidcheck,
   gtest,
+  zstd,
   runCommand,
 
   # Configuration Options
@@ -30,7 +31,8 @@ mkMesonExecutable (finalAttrs: {
     nix-util-test-support
     rapidcheck
     gtest
-  ];
+  ]
+  ++ lib.optional (lib.versionAtLeast version "2.35pre") zstd;
 
   mesonFlags = [
   ];
diff --git a/pkgs/tools/package-management/nix/modular/src/libutil/package.nix b/pkgs/tools/package-management/nix/modular/src/libutil/package.nix
index 4be08b14bf60..3eda8ac3011d 100644
--- a/pkgs/tools/package-management/nix/modular/src/libutil/package.nix
+++ b/pkgs/tools/package-management/nix/modular/src/libutil/package.nix
@@ -11,6 +11,7 @@
   libsodium,
   nlohmann_json,
   openssl,
+  zstd,
 
   # Configuration Options
 
@@ -27,6 +28,7 @@ mkMesonLibrary (finalAttrs: {
     brotli
   ]
   ++ lib.optional (lib.versionAtLeast version "2.27") libblake3
+  ++ lib.optional (lib.versionAtLeast version "2.35pre") zstd
   ++ [
     libsodium
     openssl
