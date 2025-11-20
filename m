From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mold: switch to wrapped by default
Date: Thu, 20 Nov 2025 15:48:59 +0000
Message-ID: <461050.c3558769468@nixpkgs.nixlore.dev>
In-Reply-To: <461050@nixpkgs.nixlore.dev>
References: <461050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461050#issuecomment-3558769468
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we can simplify even more
```diff
diff --git a/pkgs/stdenv/adapters.nix b/pkgs/stdenv/adapters.nix
index 5878cbb81a5a..b22686ecc1de 100644
--- a/pkgs/stdenv/adapters.nix
+++ b/pkgs/stdenv/adapters.nix
@@ -307,32 +307,18 @@ rec {
     if stdenv.targetPlatform.isDarwin then
       throw "Mold can't be used to emit Mach-O (Darwin) binaries"
     else
-      let
-        bintools = stdenv.cc.bintools.override {
-          extraBuildCommands = ''
-            wrap ld.mold ${../build-support/bintools-wrapper/ld-wrapper.sh} ${pkgs.buildPackages.mold}/bin/ld.mold
-            wrap ${stdenv.cc.bintools.targetPrefix}ld.mold ${../build-support/bintools-wrapper/ld-wrapper.sh} ${pkgs.buildPackages.mold}/bin/ld.mold
-            wrap ${stdenv.cc.bintools.targetPrefix}ld ${../build-support/bintools-wrapper/ld-wrapper.sh} ${pkgs.buildPackages.mold}/bin/ld.mold
-          '';
-        };
-      in
       stdenv.override (
         old:
         {
           allowedRequisites = null;
-          cc = stdenv.cc.override { inherit bintools; };
-          # gcc >12.1.0 supports '-fuse-ld=mold'
-          # the wrap ld above in bintools supports gcc <12.1.0 and shouldn't harm >12.1.0
-          # https://github.com/rui314/mold#how-to-use
+          cc = stdenv.cc.override {
+            bintools = pkgs.buildPackages.mold;
+          };
+          # All currently-packaged versions of GCC and Clang support '-fuse-ld=mold'.
+          mkDerivationFromStdenv = extendMkDerivationArgs old (args: {
+            NIX_CFLAGS_LINK = toString (args.NIX_CFLAGS_LINK or "") + " -fuse-ld=mold";
+          });
         }
-        //
-          lib.optionalAttrs
-            (stdenv.cc.isClang || (stdenv.cc.isGNU && lib.versionAtLeast stdenv.cc.version "12"))
-            {
-              mkDerivationFromStdenv = extendMkDerivationArgs old (args: {
-                NIX_CFLAGS_LINK = toString (args.NIX_CFLAGS_LINK or "") + " -fuse-ld=mold";
-              });
-            }
       );
 
   useWildLinker =
@@ -343,11 +329,7 @@ rec {
       stdenv.override (prev: {
         allowedRequisites = null;
         cc = prev.cc.override {
-          bintools = prev.cc.bintools.override {
-            extraBuildCommands = ''
-              ln -fs ${pkgs.buildPackages.wild}/bin/* "$out/bin"
-            '';
-          };
+          bintools = pkgs.buildPackages.wild;
         };
       });
 
```
I suspect sure this attempt to mash together to bintools wrappings was in error.
