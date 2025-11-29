From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ghc (armv7l cross)
Date: Sat, 29 Nov 2025 10:08:13 +0000
Message-ID: <466116.c3591528381@nixpkgs.nixlore.dev>
In-Reply-To: <466116@nixpkgs.nixlore.dev>
References: <466116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/466116#issuecomment-3591528381
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It builds at [fb5e536](https://github.com/NixOS/nixpkgs/commit/fb5e53615b4734ca6eaeeb54b84b8000cdae0389)

That doesn't really narrow it down, i.e. that means both the GHC version and the LLVM version used have changed.

I would encourage you to report the crash (as indicated by the error message) to the LLVM project (and link the issue here). They usually are swift with crash fixes even if they result from rather pathological code generation on GHC's part. You can instruct GHC to keep around the intermediate LLVM bitcode files, so you can even attach them to your bug report if you run the Nix build with `--keep-failed`. For this you need to add the `-keep-llvm-files` flag to GHCs command line (untested):

```diff
diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
index e32880fb02b7..bcab48cd4ab0 100644
--- a/pkgs/development/compilers/ghc/common-hadrian.nix
+++ b/pkgs/development/compilers/ghc/common-hadrian.nix
@@ -329,6 +329,7 @@ let
   hasHaddock = stdenv.hostPlatform == stdenv.targetPlatform;
 
   hadrianSettings =
+    [ "*.*.ghc.*.opts += -keep-llvm-files" ]
     # -fexternal-dynamic-refs apparently (because it's not clear from the
     # documentation) makes the GHC RTS able to load static libraries, which may
     # be needed for TemplateHaskell. This solution was described in
```
