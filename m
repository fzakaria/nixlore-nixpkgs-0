From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nix-prefetch-scripts: reduce closure sizes
Date: Tue, 25 Nov 2025 07:29:01 +0000
Message-ID: <462164.rc2558826049@nixpkgs.nixlore.dev>
In-Reply-To: <462164.rc2557083664@nixpkgs.nixlore.dev>
References: <462164@nixpkgs.nixlore.dev> <462164.rc2557083664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462164#discussion_r2558826049
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix-prefetch-scripts/default.nix b/pkgs/tools/package-management/nix-prefetch-scripts/default.nix
> @@ -22,37 +24,38 @@
> [...]
> -      preferLocalBuild = true;
> -
> -      meta = with lib; {
> +      executable = true;
> +      destination = "/bin/nix-prefetch-${tool}";
> +      text =
> +        # nix-hash + nix-store on system PATH to avoid cyclic dependencies
> +        # sh

`nix-hash` & `nix-store` are used in all scripts, however, if you add `nix` as a `callPackage` dependency for adding it to the `$PATH`, you will get an infinite recursion issue (an issue at present). Looking at this on the default branch
```diff
diff --git i/pkgs/tools/package-management/nix-prefetch-scripts/default.nix w/pkgs/tools/package-management/nix-prefetch-scripts/default.nix
index c29ffbc84924..e9b6f4066f41 100644
--- i/pkgs/tools/package-management/nix-prefetch-scripts/default.nix
+++ w/pkgs/tools/package-management/nix-prefetch-scripts/default.nix
@@ -18,6 +18,7 @@
   mercurial,
   pijul,
   subversion,
+  nix,
 }:
 
 let
@@ -41,6 +42,7 @@ let
               ++ [
                 coreutils
                 gnused
+                nix
               ]
             )
           } \
```
```sh-session
$ nix-build -A nix-prefetch-scripts
error:
       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'nix-prefetch-scripts'
         whose name attribute is located at /nixpkgs/pkgs/stdenv/generic/make-derivation.nix:541:13

       … while evaluating attribute 'passAsFile' of derivation 'nix-prefetch-scripts'
         at /nixpkgs/pkgs/build-support/trivial-builders/default.nix:81:9:
           80|         inherit buildCommand name;
           81|         passAsFile = [ "buildCommand" ] ++ (derivationArgs.passAsFile or [ ]);
             |         ^
           82|       }

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: infinite recursion encountered
```
This is why even at present the `$PATH` is prepended with `makeWrapper`. This is also how I found `gnugrep` & friends were required as we had been implicitly using the system version for those like it appears we make need to do with `nix-store` & `nix-hash`.
