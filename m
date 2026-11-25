From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zstd: clean up outputs, simplify
Date: Wed, 25 Nov 2026 13:54:17 +0000
Message-ID: <593076.patch.aa374ce629a1@nixpkgs.nixlore.dev>
In-Reply-To: <593076@nixpkgs.nixlore.dev>
References: <593076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593076/commits/aa374ce629a150f8fa99155f8dff02b3d44342ed
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

a series of largely-subjective changes that make this derivation easier,
to understand, in my view.

- let splicing handle taking cmakeMinimal from pkgsBuildHost
- sometimes include buildContrib even when build != host by conditioning
  on canExecute
- let cmakeFlags use the much more standard list-of-cmakeBool's instead
  of cooking up a new construct that prefixes ZSTD. arguably the most
  subjective change here, but imo is much more *familiar* and makes it
  much more clear what is going on.
- let stdenv handle disabling doCheck if build can't execute host, i.e.
  set to true
- fix patching the paths in zstdless, which hasn't used zstdcat in years
- move pzstd into $bin instead of $out, where it was incorrectly being
  installed before
- move the html manual into a $doc output where applicable
- check versions, just to make sure binaries are being patched correctly
- specify the license using the correct combinators
- some other small & subjective style changes
---
 pkgs/by-name/zs/zstd/package.nix | 80 ++++++++++++++++----------------
 1 file changed, 41 insertions(+), 39 deletions(-)

diff --git a/pkgs/by-name/zs/zstd/package.nix b/pkgs/by-name/zs/zstd/package.nix
index 3cb9bf7c57a8..67c9f862921d 100644
--- a/pkgs/by-name/zs/zstd/package.nix
+++ b/pkgs/by-name/zs/zstd/package.nix
@@ -2,17 +2,17 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  buildPackages,
+  cmakeMinimal,
   bashNonInteractive,
   gnugrep,
   fixDarwinDylibNames,
   file,
+  versionCheckHook,
   legacySupport ? false,
   static ? stdenv.hostPlatform.isStatic, # generates static libraries *only*
   enableStatic ? static,
   # these need to be ran on the host, thus disable when cross-compiling
-  buildContrib ? stdenv.hostPlatform == stdenv.buildPlatform,
-  doCheck ? stdenv.hostPlatform == stdenv.buildPlatform,
+  buildContrib ? stdenv.buildPlatform.canExecute stdenv.hostPlatform,
   nix-update-script,
 
   # for passthru.tests
@@ -42,14 +42,6 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-bzIcrgp7uYeJ+LEv6Nb9Nd41jGfJvUvDZ0nxQBu5Tvo=";
   };
 
-  nativeBuildInputs = [
-    buildPackages.cmakeMinimal
-  ]
-  ++ lib.optional stdenv.hostPlatform.isDarwin fixDarwinDylibNames;
-  buildInputs = lib.optional stdenv.hostPlatform.isUnix bashNonInteractive;
-
-  strictDeps = true;
-
   patches = [
     # This patches makes sure we do not attempt to use the MD5 implementation
     # of the host platform when running the tests
@@ -66,16 +58,13 @@ stdenv.mkDerivation (finalAttrs: {
       tests/playTests.sh
   '';
 
-  cmakeFlags =
-    lib.attrsets.mapAttrsToList (name: value: "-DZSTD_${name}:BOOL=${if value then "ON" else "OFF"}")
-      {
-        BUILD_SHARED = !static;
-        BUILD_STATIC = enableStatic;
-        BUILD_CONTRIB = buildContrib;
-        PROGRAMS_LINK_SHARED = !static;
-        LEGACY_SUPPORT = legacySupport;
-        BUILD_TESTS = doCheck;
-      };
+  nativeBuildInputs = [
+    cmakeMinimal
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [ fixDarwinDylibNames ];
+  buildInputs = lib.optionals stdenv.hostPlatform.isUnix [ bashNonInteractive ];
+
+  strictDeps = true;
 
   cmakeDir = "../build/cmake";
   dontUseCmakeBuildDir = true;
@@ -83,8 +72,17 @@ stdenv.mkDerivation (finalAttrs: {
     mkdir -p build_ && cd $_
   '';
 
+  cmakeFlags = [
+    (lib.cmakeBool "ZSTD_BUILD_CONTRIB" buildContrib)
+    (lib.cmakeBool "ZSTD_BUILD_SHARED" (!static))
+    (lib.cmakeBool "ZSTD_BUILD_STATIC" enableStatic)
+    (lib.cmakeBool "ZSTD_BUILD_TESTS" finalAttrs.finalPackage.doCheck)
+    (lib.cmakeBool "ZSTD_PROGRAMS_LINK_SHARED" (!static))
+    (lib.cmakeBool "ZSTD_LEGACY_SUPPORT" legacySupport)
+  ];
+
+  doCheck = true;
   nativeCheckInputs = [ file ];
-  inherit doCheck;
   checkPhase = ''
     runHook preCheck
     # Patch shebangs for playTests
@@ -94,36 +92,37 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   preInstall = ''
-    mkdir -p $bin/bin
     substituteInPlace ../programs/zstdgrep \
-      --replace ":-grep" ":-${gnugrep}/bin/grep" \
-      --replace ":-zstdcat" ":-$bin/bin/zstdcat"
+      --replace-fail ":-grep" ":-${gnugrep}/bin/grep" \
+      --replace-fail ":-zstdcat" ":-$bin/bin/zstdcat"
 
     substituteInPlace ../programs/zstdless \
-      --replace "zstdcat" "$bin/bin/zstdcat"
-  ''
-  + lib.optionalString buildContrib (
-    ''
-      cp contrib/pzstd/pzstd $bin/bin/pzstd
-    ''
-    + lib.optionalString stdenv.hostPlatform.isDarwin ''
-      install_name_tool -change @rpath/libzstd.1.dylib $out/lib/libzstd.1.dylib $bin/bin/pzstd
-    ''
-  );
+      --replace-fail ":-zstd" ":-$bin/bin/zstd"
+  '';
 
+  postInstall = ''
+    moveToOutput bin/pzstd $bin
+  ''
+  + lib.optionalString (buildContrib && stdenv.hostPlatform.isDarwin) ''
+    install_name_tool -change @rpath/libzstd.1.dylib $out/lib/libzstd.1.dylib $bin/bin/pzstd
+  ''
   # replace invalid symlinks when executable suffix is .exe
-  postInstall = lib.optionalString stdenv.hostPlatform.isCygwin ''
+  + lib.optionalString stdenv.hostPlatform.isCygwin ''
     for link in unzstd zstdcat zstdmt; do
       ln -sf zstd.exe $bin/bin/$link
     done
   '';
 
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
   outputs = [
     "bin"
     "dev"
+    "out"
   ]
-  ++ lib.optional stdenv.hostPlatform.isUnix "man"
-  ++ [ "out" ];
+  ++ lib.optionals buildContrib [ "doc" ]
+  ++ lib.optionals stdenv.hostPlatform.isUnix [ "man" ];
 
   passthru = {
     updateScript = nix-update-script { };
@@ -159,7 +158,10 @@ stdenv.mkDerivation (finalAttrs: {
     '';
     homepage = "https://facebook.github.io/zstd/";
     changelog = "https://github.com/meta/zstd/blob/v${finalAttrs.version}/CHANGELOG";
-    license = lib.licenses.bsd3; # Or, at your opinion, GPL-2.0-only.
+    license = lib.licenses.OR [
+      lib.licenses.bsd3
+      lib.licenses.gpl2Only
+    ];
     mainProgram = "zstd";
     platforms = lib.platforms.all;
     identifiers.cpeParts = lib.meta.cpeFullVersionWithVendor "facebook" finalAttrs.version // {
