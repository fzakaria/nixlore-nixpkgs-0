From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dart: fix cross compilation
Date: Sun, 21 Dec 2025 03:07:15 +0000
Message-ID: <472861.patch.d18f3de1186e@nixpkgs.nixlore.dev>
In-Reply-To: <472861@nixpkgs.nixlore.dev>
References: <472861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472861/commits/d18f3de1186ecb2c77dd03052b335fe2f306b168
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes:
- `nix-build -A pkgsCross.aarch64-multiplatform.buildPackages.dart`,
  as well as its tests:
  - `pkgsCross.aarch64-multiplatform.buildPackages.dart.tests.testCompile`
  - `pkgsCross.aarch64-multiplatform.buildPackages.dart.tests.testCreate`

`bintools` is special, and `pkgs/top-level/all-packages.nix` includes
this note above the `bintools-unwrapped` definition:

> Note when > cross compiling these are used not for this stage but
> the *next* stage. That is why we choose using this stage's target
> platform / next stage's host platform.

i.e. the bintools for "this stage" is actually `buildPackages.bintools`.
that's what splicing would give if the dart derivation accessed bintools
via `nativeBuildInputs = [ bintools ]`.

further evidence for this change is that this existing code is querying
an attribute of the `targetPlatform` based on a property of the `hostPlatform`:
```
lib.optionalString (stdenv.hostPlatform.isLinux) ''
   find $out/bin -executable -type f -exec patchelf --set-interpreter ${bintools.dynamicLinker} {} \;
''
```

`bintools.dynamicLinker` is defined in
pkgs/build-support/bintools-wrapper/default.nix:
```
dynamicLinker =
  if sharedLibraryLoader == null then
    ""
  else if targetPlatform.libc == "musl" then
    "${sharedLibraryLoader}/lib/ld-musl-*"
  else if targetPlatform.libc == "uclibc" then
...
```

we're patching binaries just built for the hostPlatform, so
we can shift the `dynamicLinker` to also be for the hostPlatform
by referencing `buildPackages.bintools.dynamicLinker`.
---
 pkgs/development/compilers/dart/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/dart/default.nix b/pkgs/development/compilers/dart/default.nix
index 5f711e071486..fef867a7b046 100644
--- a/pkgs/development/compilers/dart/default.nix
+++ b/pkgs/development/compilers/dart/default.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchurl,
   unzip,
-  bintools,
+  buildPackages,
   versionCheckHook,
   runCommand,
   cctools,
@@ -29,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
     cp -R . $out
   ''
   + lib.optionalString (stdenv.hostPlatform.isLinux) ''
-    find $out/bin -executable -type f -exec patchelf --set-interpreter ${bintools.dynamicLinker} {} \;
+    find $out/bin -executable -type f -exec patchelf --set-interpreter ${buildPackages.bintools.dynamicLinker} {} \;
   ''
   + ''
     runHook postInstall
