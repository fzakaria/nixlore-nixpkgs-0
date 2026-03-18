From: "Winter M" <winter@antithesis.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lix: don't include `builtinDeps` as a bash variable
Date: Wed, 18 Mar 2026 20:16:57 +0000
Message-ID: <501131.patch.2a729c6f81bc@nixpkgs.nixlore.dev>
In-Reply-To: <501131@nixpkgs.nixlore.dev>
References: <501131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501131/commits/2a729c6f81bce4e9223360839379f4ee72204c54
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was causing Lix versions that don't use the dep closure to pull it
in anyways.
---
 .../package-management/lix/common-lix.nix     | 65 ++++++++++---------
 1 file changed, 33 insertions(+), 32 deletions(-)

diff --git a/pkgs/tools/package-management/lix/common-lix.nix b/pkgs/tools/package-management/lix/common-lix.nix
index ec806a25ceeb..e063fabba0c6 100644
--- a/pkgs/tools/package-management/lix/common-lix.nix
+++ b/pkgs/tools/package-management/lix/common-lix.nix
@@ -124,40 +124,10 @@ let
       ''
         substitute $inputPath $out --replace-fail @deps@ "$(cat ${deps})"
       '';
-in
-# gcc miscompiles coroutines at least until 13.2, possibly longer
-# do not remove this check unless you are sure you (or your users) will not report bugs to Lix upstream about GCC miscompilations.
-assert lib.assertMsg (enableStrictLLVMChecks && isLLVMOnly -> stdenv.cc.isClang)
-  "Lix upstream strongly discourage the usage of GCC to compile Lix as there's known miscompilations in important places. If you are a compiler developer, please get in touch with us.";
-stdenv.mkDerivation (finalAttrs: {
-  pname = "lix";
-
-  version = "${version}${suffix}";
-  env.VERSION_SUFFIX = suffix;
-
-  inherit src patches;
-
-  outputs = [
-    "out"
-    "dev"
-  ]
-  ++ lib.optionals enableDocumentation [
-    "man"
-    "doc"
-    "devdoc"
-  ];
-
-  strictDeps = true;
-  disallowedReferences = lib.optionals isLLVMOnly [
-    # We don't want the Clang.
-    stdenv.cc.cc
-    # We don't want the underlying GCC neither!
-    stdenv.cc.cc.stdenv.cc.cc
-  ];
-  __structuredAttrs = true;
 
   # dep closure for builtin builders in meson array form for immediate use
   builtinDeps =
+    finalAttrs:
     if stdenv.hostPlatform.isStatic then
       builtins.toFile "lix-static-dep-closure" "[]"
     else
@@ -186,6 +156,37 @@ stdenv.mkDerivation (finalAttrs: {
           closure="$(printf ", '%s'" "''${closure[@]}")"
           printf "[%s]" "''${closure:2}" >$out
         '';
+in
+# gcc miscompiles coroutines at least until 13.2, possibly longer
+# do not remove this check unless you are sure you (or your users) will not report bugs to Lix upstream about GCC miscompilations.
+assert lib.assertMsg (enableStrictLLVMChecks && isLLVMOnly -> stdenv.cc.isClang)
+  "Lix upstream strongly discourage the usage of GCC to compile Lix as there's known miscompilations in important places. If you are a compiler developer, please get in touch with us.";
+stdenv.mkDerivation (finalAttrs: {
+  pname = "lix";
+
+  version = "${version}${suffix}";
+  env.VERSION_SUFFIX = suffix;
+
+  inherit src patches;
+
+  outputs = [
+    "out"
+    "dev"
+  ]
+  ++ lib.optionals enableDocumentation [
+    "man"
+    "doc"
+    "devdoc"
+  ];
+
+  strictDeps = true;
+  disallowedReferences = lib.optionals isLLVMOnly [
+    # We don't want the Clang.
+    stdenv.cc.cc
+    # We don't want the underlying GCC neither!
+    stdenv.cc.cc.stdenv.cc.cc
+  ];
+  __structuredAttrs = true;
 
   # We only include CMake so that Meson can locate toml11, which only ships CMake dependency metadata.
   dontUseCmakeConfigure = true;
@@ -373,7 +374,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals (lib.versionAtLeast version "2.95") [
     "--${
       if stdenv.hostPlatform != stdenv.buildPlatform then "cross" else "native"
-    }-file=${mesonCrossFile finalAttrs.builtinDeps}"
+    }-file=${mesonCrossFile (builtinDeps finalAttrs)}"
   ];
 
   ninjaFlags = [ "-v" ];
