From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mold: switch to wrapped by default
Date: Thu, 20 Nov 2025 16:11:02 +0000
Message-ID: <461050.c3558879360@nixpkgs.nixlore.dev>
In-Reply-To: <461050@nixpkgs.nixlore.dev>
References: <461050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461050#issuecomment-3558879360
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would be nice, but unfortunately does not work. My initial version also failed for cross. Here is what works:
```diff
diff --git c/pkgs/stdenv/adapters.nix i/pkgs/stdenv/adapters.nix
index 5878cbb81a5a..6b16f43b8de3 100644
--- c/pkgs/stdenv/adapters.nix
+++ i/pkgs/stdenv/adapters.nix
@@ -310,9 +310,13 @@ rec {
       let
         bintools = stdenv.cc.bintools.override {
           extraBuildCommands = ''
-            wrap ld.mold ${../build-support/bintools-wrapper/ld-wrapper.sh} ${pkgs.buildPackages.mold}/bin/ld.mold
-            wrap ${stdenv.cc.bintools.targetPrefix}ld.mold ${../build-support/bintools-wrapper/ld-wrapper.sh} ${pkgs.buildPackages.mold}/bin/ld.mold
-            wrap ${stdenv.cc.bintools.targetPrefix}ld ${../build-support/bintools-wrapper/ld-wrapper.sh} ${pkgs.buildPackages.mold}/bin/ld.mold
+            pushd $out/bin
+            ln -s ${pkgs.buildPackages.mold}/bin/${stdenv.cc.bintools.targetPrefix}ld.mold ${stdenv.cc.bintools.targetPrefix}ld.mold
+          '' # Pre-generated configure scripts call the linker binary without the target prefix when cross compiling.
+          + lib.optionalString (stdenv.cc.bintools.targetPrefix != "") ''
+            ln -s ${stdenv.cc.bintools.targetPrefix}ld.mold ld.mold
+          '' + ''
+            popd
           '';
         };
       in
```

Tested with:
```nix
let
  overlay = finalPkgs: prevPkgs: {
    hello = prevPkgs.hello.override {
      stdenv = finalPkgs.useMoldLinker finalPkgs.stdenv;
    };
  };
  pkgs = import ./. { overlays = [ overlay ]; };
in
{
  native = pkgs.hello;
  cross = pkgs.pkgsCross.aarch64-multiplatform.hello;
}
```
