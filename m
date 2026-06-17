From: "mjoerg" <mjoerg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edk2: 202602 -> 202605
Date: Wed, 17 Jun 2026 07:32:58 +0000
Message-ID: <532363.rc3426369673@nixpkgs.nixlore.dev>
In-Reply-To: <532363.rc3422292142@nixpkgs.nixlore.dev>
References: <532363@nixpkgs.nixlore.dev> <532363.rc3422292142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532363#discussion_r3426369673
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ed/edk2/package.nix b/pkgs/by-name/ed/edk2/package.nix
> @@ -33,27 +32,22 @@ in
> [...]
> -      # pass targetPrefix as an env var
> -      (fetchpatch {
> -        url = "https://src.fedoraproject.org/rpms/edk2/raw/08f2354cd280b4ce5a7888aa85cf520e042955c3/f/0021-Tweak-the-tools_def-to-support-cross-compiling.patch";
> -        hash = "sha256-E1/fiFNVx0aB1kOej2DJ2DlBIs9tAAcxoedym2Zhjxw=";
> -      })
> -
> +      ./Tweak-the-tools_def-to-support-cross-compiling.patch
>        ./fix-cross-compilation-antlr-dlg.patch

Instead of the patch we could also set `GCC_BIN` in addition to `GCC_${targetArch}_PREFIX`:
```diff
--- a/pkgs/by-name/ed/edk2/package.nix
+++ b/pkgs/by-name/ed/edk2/package.nix
@@ -28,6 +28,11 @@ let
       "LOONGARCH64"
     else
       throw "Unsupported architecture";
+
+  # The toolchain definition uses different variables for different architectures.
+  targetPrefixes = lib.genAttrs [ "GCC_BIN" "GCC_${targetArch}_PREFIX" ] (
+    lib.const stdenv.cc.targetPrefix
+  );
 in
 
 stdenv.mkDerivation (finalAttrs: {
@@ -46,10 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
     name = "edk2-${finalAttrs.version}-unvendored-src";
     src = finalAttrs.srcWithVendoring;
 
-    patches = [
-      ./Tweak-the-tools_def-to-support-cross-compiling.patch
-      ./fix-cross-compilation-antlr-dlg.patch
-    ];
+    patches = [ ./fix-cross-compilation-antlr-dlg.patch ];
 
     postPatch = ''
       # de-vendor OpenSSL
@@ -100,10 +102,8 @@ stdenv.mkDerivation (finalAttrs: {
       + lib.optionalString (stdenv.cc.isGNU) " -Wno-error=stringop-truncation"
       + lib.optionalString (stdenv.hostPlatform.isDarwin) " -Wno-error=macro-redefined";
     PYTHON_COMMAND = lib.getExe pythonEnv;
-    # trick taken from https://src.fedoraproject.org/rpms/edk2/blob/08f2354cd280b4ce5a7888aa85cf520e042955c3/f/edk2.spec#_319
-    ${"GCC_${targetArch}_PREFIX"} = stdenv.cc.targetPrefix;
-
-  };
+  }
+  // targetPrefixes;
 
   hardeningDisable = [
     "format"
@@ -206,10 +206,8 @@ stdenv.mkDerivation (finalAttrs: {
           "env"
         ]
         // {
-          env = {
-            ${"GCC_${targetArch}_PREFIX"} = stdenv.cc.targetPrefix;
-          }
-          // (attrs.env or { });
+          # Preserve target prefixes in order to not break compilation.
+          env = targetPrefixes // (attrs.env or { });
         }
       );
   };
```
