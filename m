From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rust-bindgen/rustPlatform.bindgenHook: Missing target triplet (& ABI) fixes from CC wrapper
Date: Mon, 09 Feb 2026 14:32:04 +0000
Message-ID: <473862.c3872075407@nixpkgs.nixlore.dev>
In-Reply-To: <473862@nixpkgs.nixlore.dev>
References: <473862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/473862#issuecomment-3872075407
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```diff
diff --git a/pkgs/development/tools/rust/bindgen/default.nix b/pkgs/development/tools/rust/bindgen/default.nix
index 393b89a4acb4..dc913b887a09 100644
--- a/pkgs/development/tools/rust/bindgen/default.nix
+++ b/pkgs/development/tools/rust/bindgen/default.nix
@@ -1,4 +1,6 @@
 {
+  stdenv,
+  lib,
   rust-bindgen-unwrapped,
   zlib,
   bash,
@@ -7,6 +9,13 @@
 }:
 let
   clang = rust-bindgen-unwrapped.clang;
+  hasUnsupportedGnuSuffix = lib.hasPrefix "gnuabielfv" stdenv.targetPlatform.parsed.abi.name;
+  clangCompatibleConfig =
+    if hasUnsupportedGnuSuffix then
+      lib.removeSuffix (lib.removePrefix "gnu" stdenv.targetPlatform.parsed.abi.name) stdenv.targetPlatform.config
+    else
+      stdenv.targetPlatform.config;
+  explicitAbiValue = if hasUnsupportedGnuSuffix then stdenv.targetPlatform.parsed.abi.abi else "";
   self =
     runCommand "rust-bindgen-${rust-bindgen-unwrapped.version}"
       {
@@ -49,7 +58,9 @@ let
           --replace-fail "@bash@" "${bash}" \
           --replace-fail "@cxxincludes@" "$cxxincludes" \
           --replace-fail "@cincludes@" "$cincludes" \
-          --replace-fail "@unwrapped@" "${rust-bindgen-unwrapped}"
+          --replace-fail "@unwrapped@" "${rust-bindgen-unwrapped}" \
+          --replace-fail "@defaultTarget@" "${clangCompatibleConfig}" \
+          --replace-fail "@explicitAbiValue@" "${explicitAbiValue}"
         chmod +x $out/bin/bindgen
       '';
 in
diff --git a/pkgs/development/tools/rust/bindgen/wrapper.sh b/pkgs/development/tools/rust/bindgen/wrapper.sh
index 4311b9720aa8..d041ac1aadc9 100755
--- a/pkgs/development/tools/rust/bindgen/wrapper.sh
+++ b/pkgs/development/tools/rust/bindgen/wrapper.sh
@@ -27,8 +27,13 @@ fi;
 if [[ -n "$NIX_DEBUG" ]]; then
   set -x;
 fi;
+targetflags="-target @defaultTarget@"
+explicitAbiValue="@explicitAbiValue@"
+if [[ -n "$explicitAbiValue" ]]; then
+  targetflags="$targetflags -mabi=$explicitAbiValue"
+fi
 # shellcheck disable=SC2086
 # cxxflags and NIX_CFLAGS_COMPILE should be word-split
-exec -a "$0" @unwrapped@/bin/bindgen "$@" $sep $cxxflags @cincludes@ $NIX_CFLAGS_COMPILE
+exec -a "$0" @unwrapped@/bin/bindgen "$@" $sep $cxxflags @cincludes@ $targetflags $NIX_CFLAGS_COMPILE
 # note that we add the flags after $@ which is incorrect. This is only for the sake
 # of simplicity.
```

This (basically copy-pasting what cc-wrapper is doing, but without the check for an already-supplied `-(-)target` flag) seems to get `pkgsCross.ppc64-elfv1.mesa` as far as it currently does on hardware (#456839). I feel like the lack of yielding to an already-supplied `-(-)target` could cause issues though…
