From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] go_1_{26,27}: stop misusing build script environment variables
Date: Sun, 27 Sep 2026 23:22:33 +0000
Message-ID: <565635.rc4117433583@nixpkgs.nixlore.dev>
In-Reply-To: <565635.rc4117349567@nixpkgs.nixlore.dev>
References: <565635@nixpkgs.nixlore.dev> <565635.rc4117349567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565635#discussion_r4117433583
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go/1.26.nix b/pkgs/development/compilers/go/1.26.nix
> @@ -92,10 +86,9 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    // lib.optionalAttrs isCross {
> -    # {CC,CXX}_FOR_TARGET must be only set for cross compilation case as go expect those
> -    # to be different from CC/CXX
> -    CC_FOR_TARGET = "${targetCC}/bin/${targetCC.targetPrefix}cc";
> -    CXX_FOR_TARGET = "${targetCC}/bin/${targetCC.targetPrefix}c++";
> +    # {CC,CXX}_FOR_TARGET is the compiler for the OS/arch we're building for
> +    CC_FOR_TARGET = "${stdenv.cc}/bin/${stdenv.cc.targetPrefix}cc";
> +    CXX_FOR_TARGET = "${stdenv.cc}/bin/${stdenv.cc.targetPrefix}c++";

oh nope, i forgot. if you just drop all of them (e.g. do this on top of this PR)
```patch
diff --git a/pkgs/development/compilers/go/1.26.nix b/pkgs/development/compilers/go/1.26.nix
index f6047f89b2..4541f501b7 100644
--- a/pkgs/development/compilers/go/1.26.nix
+++ b/pkgs/development/compilers/go/1.26.nix
@@ -84,11 +84,6 @@
         1;

     GOROOT_BOOTSTRAP = "${goBootstrap}/share/go";
-  }
-  // lib.optionalAttrs isCross {
-    # {CC,CXX}_FOR_TARGET is the compiler for the OS/arch we're building for
-    CC_FOR_TARGET = "${stdenv.cc}/bin/${stdenv.cc.targetPrefix}cc";
-    CXX_FOR_TARGET = "${stdenv.cc}/bin/${stdenv.cc.targetPrefix}c++";
   };

   buildPhase = ''
@@ -101,8 +96,6 @@
     export PATH=$(pwd)/bin:$PATH

     ${lib.optionalString isCross ''
-      # "Command line to run to compile C code for GOHOSTARCH."
-      export CC=${buildPackages.stdenv.cc}/bin/cc
       # Prefer external linker for cross when CGO is supported, since
       # we haven't taught go's internal linker to pick the correct ELF
       # interpreter for cross
```
something like `pkgsCross.aarch64-multiplatform.go` fails to build with:
```
Building Go cmd/dist using /nix/store/pqcj05c58va19l093w8hq96axnqlx3f7-go-1.24.13-linux-amd64-bootstrap/share/go. (go1.24.13 linux/amd64)
# _/build/go/src/cmd/dist                                                                                                  loadinternal: cannot find runtime/cgo
/nix/store/pqcj05c58va19l093w8hq96axnqlx3f7-go-1.24.13-linux-amd64-bootstrap/share/go/pkg/tool/linux_amd64/link: running aarch64-unknown-linux-gnu-gcc failed: exit status 1
/nix/store/0hvd25jcaxcq45gkrgwqmd4gfqixg99h-aarch64-unknown-linux-gnu-gcc-wrapper-15.3.0/bin/aarch64-unknown-linux-gnu-gcc -m64 -o $WORK/b001/exe/a.out -rdynamic /build/go-link-4184730113/go.o
aarch64-unknown-linux-gnu-gcc: error: unrecognized command-line option '-m64'
```
you definitely need some sort of specification of the compiler, or the linking breaks. or maybe this is a question of internal vs. external linkage? not sure.
