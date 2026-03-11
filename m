From: "Patryk27" <Patryk27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clang-tools: Respect $CLANGD_FLAGS in wrapper
Date: Wed, 11 Mar 2026 17:15:46 +0000
Message-ID: <498874.rc2919804396@nixpkgs.nixlore.dev>
In-Reply-To: <498874.rc2918571340@nixpkgs.nixlore.dev>
References: <498874@nixpkgs.nixlore.dev> <498874.rc2918571340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498874#discussion_r2919804396
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/clang-tools/wrapper b/pkgs/development/compilers/llvm/common/clang-tools/wrapper
> @@ -46,6 +46,13 @@ for arg in "$@"; do
>    fi
>  done
>  
> +# clangd also takes arguments via $CLANGD_FLAGS, so we have to check those too
> +if [[ $(basename $0) == "clangd" ]]; then
> +  if [[ $CLANGD_FLAGS == *"--query-driver"* ]]; then

I think we can reuse the loop we already have:
```bash
for arg in "$@" "${CLANG_FLAGS:=}"; do
```
Otherwise it's easy to get a false positive, e.g. this succeeds but shouldn't:
```patch
diff --git a/pkgs/development/compilers/llvm/common/clang-tools/default.nix b/pkgs/development/compilers/llvm/common/clang-tools/default.nix
index 6d666088c95e..22f6a13193c2 100644
--- a/pkgs/development/compilers/llvm/common/clang-tools/default.nix
+++ b/pkgs/development/compilers/llvm/common/clang-tools/default.nix
@@ -86,7 +86,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru.tests.environmentErr =
     let
-      src = writeText "main.cpp" ''
+      src = writeText "test--query-driver.cpp" ''
         #include <iostream>
 
         int main() {
@@ -96,7 +96,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     in
     runCommand "clang-tools-test-environment-err" { } ''
-       (CLANGD_FLAGS="--query-driver='**'" ${finalAttrs.finalPackage}/bin/clangd --check=${src} 2>&1 || true) \
+       (CLANGD_FLAGS='--check=${src}' ${finalAttrs.finalPackage}/bin/clangd 2>&1 || true) \
           | grep 'use of undeclared identifier'
 
       touch $out
```
... and I'm afraid it will bamboozle someone sooner or later 😅
