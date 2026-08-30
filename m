From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 017/100] swiftPackages_ng.swift-corelibs-libdispatch: build the Swift overlay
Date: Sun, 30 Aug 2026 03:42:38 +0000
Message-ID: <557896.patch.f0edcf6f72e7@nixpkgs.nixlore.dev>
In-Reply-To: <557896@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896/commits/f0edcf6f72e756d26af51cd213caa427b4b740a9
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../sw/swift-corelibs-libdispatch/package.nix | 44 ++++++++++++++++---
 .../swift_ng/by-name/sw/swiftc/package.nix    |  2 +-
 2 files changed, 40 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/compilers/swift_ng/by-name/sw/swift-corelibs-libdispatch/package.nix b/pkgs/development/compilers/swift_ng/by-name/sw/swift-corelibs-libdispatch/package.nix
index dbb318a4e9b7..e95f74521218 100644
--- a/pkgs/development/compilers/swift_ng/by-name/sw/swift-corelibs-libdispatch/package.nix
+++ b/pkgs/development/compilers/swift_ng/by-name/sw/swift-corelibs-libdispatch/package.nix
@@ -7,17 +7,30 @@
   ninja,
   stdenv,
   swift-corelibs-libdispatch,
+  swift-minimal,
   swift_release,
   swift_sources,
+  useSwift ? true, # Where to build the Swift overlay and swiftDispatch shared library.
 }:
 
 let
-  swift-corelibs-libdispatch-no-overlay-lib = placeholder "out";
-  swift-corelibs-libdispatch-no-overlay-dev = placeholder "dev";
+  swift-corelibs-libdispatch-no-overlay = swift-corelibs-libdispatch.override { useSwift = false; };
+
+  swift-corelibs-libdispatch-no-overlay-lib =
+    if useSwift then
+      lib.escapeShellArg (lib.getLib swift-corelibs-libdispatch-no-overlay)
+    else
+      placeholder "out";
+
+  swift-corelibs-libdispatch-no-overlay-dev =
+    if useSwift then
+      lib.escapeShellArg (lib.getDev swift-corelibs-libdispatch-no-overlay)
+    else
+      placeholder "dev";
 in
 
 stdenv.mkDerivation (finalAttrs: {
-  pname = "swift-corelibs-libdispatch";
+  pname = "swift-corelibs-libdispatch${lib.optionalString useSwift "-swift-overlay"}";
   version = swift_release;
 
   outputs = [
@@ -48,7 +61,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   cmakeFlags = [
     # The Swift overlay is built separately using the no-overlay derivation as a base.
-    (lib.cmakeBool "ENABLE_SWIFT" false)
+    (lib.cmakeBool "ENABLE_SWIFT" useSwift)
   ]
   ++ lib.optionals stdenv.hostPlatform.isMusl [
     # Musl requires _GNU_SOURCE or the getprogname shim fails to build.
@@ -63,6 +76,7 @@ stdenv.mkDerivation (finalAttrs: {
     cmake
     ninja
   ]
+  ++ lib.optionals useSwift [ swift-minimal ]
   ++ lib.optionals stdenv.hostPlatform.isWindows [ lld ];
 
   postInstall = ''
@@ -79,7 +93,27 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail '@dev@' ${swift-corelibs-libdispatch-no-overlay-dev} \
       --replace-fail '@out-swift@' "$out" \
       --replace-fail '@dev-swift@' "''${!outputDev}"
-  '';
+  ''
+  + lib.optionalString useSwift (
+    ''
+      mkdir -p "$dev/nix-support" "$man"
+
+      moveToOutput lib/swift "''${!outputDev}"
+
+      # Rely on `propagated-build-inputs` to propagate the non-Swift shared libraries,
+      # so with or without overlay uses the same ones.
+      rm "''${!outputLib}/lib/libdispatch$libExt" "''${!outputLib}/lib/libBlocksRuntime$libExt"
+
+      ln -s ${lib.escapeShellArg (lib.getMan swift-corelibs-libdispatch-no-overlay)}/* "$man"
+
+      echo -n ${swift-corelibs-libdispatch-no-overlay-dev} >> "$dev/nix-support/propagated-build-inputs"
+    ''
+    # Clean up the rpaths to reference the non-overlay shared libraries.
+    + lib.optionalString stdenv.hostPlatform.isElf ''
+      dylib="''${!outputLib}/lib/libswiftDispatch${stdenv.hostPlatform.extensions.sharedLibrary}"
+      patchelf --add-rpath ${swift-corelibs-libdispatch-no-overlay-lib}/lib "$dylib"
+    ''
+  );
 
   __structuredAttrs = true;
 
diff --git a/pkgs/development/compilers/swift_ng/by-name/sw/swiftc/package.nix b/pkgs/development/compilers/swift_ng/by-name/sw/swiftc/package.nix
index 88cc7853afd5..3a2f7d325177 100644
--- a/pkgs/development/compilers/swift_ng/by-name/sw/swiftc/package.nix
+++ b/pkgs/development/compilers/swift_ng/by-name/sw/swiftc/package.nix
@@ -303,7 +303,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals stdenv.hostPlatform.isDarwin [ build-sdk ]
   ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
     libuuid
-    swift-corelibs-libdispatch
+    (swift-corelibs-libdispatch.override { useSwift = false; })
   ];
 
   postInstall =
