From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_17/19]_swiftPackages.swiftc:_don=E2=80=99t_build_static_?= =?utf-8?q?libs_for_LLDB_for_6.2?=
Date: Tue, 22 Sep 2026 02:26:23 +0000
Message-ID: <565702.patch.3a899039e622@nixpkgs.nixlore.dev>
In-Reply-To: <565702@nixpkgs.nixlore.dev>
References: <565702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565702/commits/3a899039e6221975826c0b92c943cb9190669882
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LLDB is not needed to bootstrap Swift. Building and saving the static
libs from the bootstrap compiler to build LLDB is a waste of time and
storage. These libs should only built for the final Swift compiler.
---
 .../compilers/swift/by-name/sw/swiftc/package.nix         | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/swift/by-name/sw/swiftc/package.nix b/pkgs/development/compilers/swift/by-name/sw/swiftc/package.nix
index c205dbe9d494..f51fcec45e89 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swiftc/package.nix
+++ b/pkgs/development/compilers/swift/by-name/sw/swiftc/package.nix
@@ -96,6 +96,8 @@ let
 
   swiftComponents' = lib.filter isNotSwiftSyntax swiftComponents;
 
+  withStaticLibsForLLDB = bootstrapStage == 2 && lib.versions.majorMinor swift_release != "6.2";
+
   swiftPlatform = stdenv.hostPlatform.swift.platform;
 
   srcs = {
@@ -131,7 +133,7 @@ stdenv.mkDerivation (finalAttrs: {
     "doc"
     "man"
   ]
-  ++ lib.optionals (bootstrapStage == 2) [
+  ++ lib.optionals withStaticLibsForLLDB [
     # Static libs from the compiler build (needed to build LLDB).
     "static"
   ];
@@ -378,7 +380,7 @@ stdenv.mkDerivation (finalAttrs: {
       ln -s swift-frontend "''${!outputBin}/bin/swift"
       ln -s swift-frontend "''${!outputBin}/bin/swiftc"
     ''
-    + lib.optionalString (bootstrapStage == 2) (
+    + lib.optionalString withStaticLibsForLLDB (
       ''
         mkdir -p "$static/lib"
 
@@ -449,7 +451,7 @@ stdenv.mkDerivation (finalAttrs: {
     # The Swift fork of LLDB needs several internal headers and build artifacts. These are copied in `postFixup` instead
     # of in `postInstall` to prevent the multiple outputs hook from moving them to $dev. We don’t want them in
     # $dev to keep the closure size down when using `swiftc` outside of buidling LLDB.
-    lib.optionalString (bootstrapStage == 2) ''
+    lib.optionalString withStaticLibsForLLDB ''
       staticLibExt=${stdenv.hostPlatform.extensions.staticLibrary}
       sharedLibExt=${stdenv.hostPlatform.extensions.sharedLibrary}
 
