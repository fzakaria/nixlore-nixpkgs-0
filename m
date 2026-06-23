From: "kanashimia" <kanashimia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking issue for zlib
Date: Tue, 23 Jun 2026 22:02:13 +0000
Message-ID: <490999.c4783864072@nixpkgs.nixlore.dev>
In-Reply-To: <490999@nixpkgs.nixlore.dev>
References: <490999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/490999#issuecomment-4783864072
X-GitHub-Login: kanashimia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Might cmakeMinimal be sufficient to build zlib-ng maybe?

Yes, that will be needed for switching to zlib-ng, but also see why zlib to cmake switch was blocked: https://github.com/NixOS/nixpkgs/pull/491862
Darwin is the one that requires attention in particular, you can test that eval is broken there with
`nix-instantiate . -A hello --argstr system "aarch64-darwin"`

...Maybe can just do something stupid like just using using a bootstrap version of zlib,
adding it here: https://github.com/NixOS/nixpkgs/blob/632ab50a1ab16ae71f4fd131759f23566dcf6dec/pkgs/stdenv/darwin/default.nix
That seems to pass eval if I add an autoconf based zlib build in stage1, but not sure what is the correct way of doing it, and zlib exists in bootstrapTools, so maybe somehow it can be reused?

Patch, maybe something like this
```diff
diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
index d7e0dbf2c..0dfd2cc9d 100644
--- a/pkgs/stdenv/darwin/default.nix
+++ b/pkgs/stdenv/darwin/default.nix
@@ -238,6 +238,7 @@ let
       pcre2
       xar
       xz
+      zlib
       ;
   };
 
@@ -280,7 +281,6 @@ let
       ncurses
       openpam
       xcbuild
-      zlib
       ;
   };
   sdkDarwinPackages = prevStage: {
@@ -363,6 +363,10 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
         file = null;
         gnugrep = bootstrapTools;
         pbzx = bootstrapTools;
+        zlib = bootstrapTools // {
+          # perl wants .dev output of zlib for some reason...
+          dev = "/null";
+        };
 
         # Build expand-response-params with an unwrapped clang. This works because the SDK has headers and stubs,
         # which is all that’s needed.
@@ -529,6 +533,7 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
           gnugrep
           ld64
           pbzx
+          zlib
           ;
         inherit (prevStage.darwin) binutils-unwrapped sigtool;
       }
@@ -546,7 +551,7 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
       name = "bootstrap-stage1";
 
       overrides = self: super: {
-        inherit (prevStage) ccWrapperStdenv cctools ld64;
+        inherit (prevStage) ccWrapperStdenv cctools ld64 zlib;
 
         binutils-unwrapped = throw "nothing in the Darwin bootstrap should depend on GNU binutils";
         curl = throw "nothing in the Darwin bootstrap can depend on curl";
@@ -657,7 +662,7 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
     assert allDeps isFromBootstrapFiles [
       (llvmLibrariesPackages prevStage)
       (llvmToolsPackages prevStage)
-      { inherit (prevStage) ld64; }
+      { inherit (prevStage) ld64 zlib; }
     ];
 
     assert allDeps isBuiltByBootstrapFilesCompiler [
@@ -686,6 +691,7 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
           (lib.removeAttrs (bintoolsPackages prevStage) [
             "ld64"
             "cctools"
+            "zlib"
           ])
           (llvmToolsDeps prevStage)
           (sdkPackages prevStage)
@@ -696,6 +702,8 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
             # Disable ld64’s install check phase because the required LTO libraries are not built yet.
             ld64 = super.ld64.overrideAttrs { doInstallCheck = false; };
 
+            zlib = super.zlib-ng.override { withZlibCompat = true; };
+
             darwin = super.darwin.overrideScope (
               selfDarwin: superDarwin:
               darwinPackages prevStage
```
