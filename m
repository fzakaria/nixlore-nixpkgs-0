From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lix: disable AWS if not available on the host platform
Date: Sun, 21 Sep 2025 06:10:04 +0000
Message-ID: <442710.rc2365965993@nixpkgs.nixlore.dev>
In-Reply-To: <442710.rc2365862480@nixpkgs.nixlore.dev>
References: <442710@nixpkgs.nixlore.dev> <442710.rc2365862480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442710#discussion_r2365965993
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/lix/common-lix.nix b/pkgs/tools/package-management/lix/common-lix.nix
> @@ -78,7 +78,11 @@ assert lib.assertMsg (
> [...]
>    enableStatic ? stdenv.hostPlatform.isStatic,
>    enableStrictLLVMChecks ? true,
> -  withAWS ? !enableStatic && (stdenv.hostPlatform.isLinux || stdenv.hostPlatform.isDarwin),
> +  withAWS ?
> +    lib.meta.availableOn stdenv.hostPlatform aws-c-common
> +    && !enableStatic
> +    && (stdenv.hostPlatform.isLinux || stdenv.hostPlatform.isDarwin),
> +  aws-c-common,

Adding it is necessary for using it in `lib.meta.availableOn stdenv.hostPlatform aws-c-common`. And we need to check `awc-c-common` instead of `aws-sdk-cpp` because it's `awc-c-common` that explicitly doesn't support big-endian:

https://github.com/NixOS/nixpkgs/blob/8eaee110344796db060382e15d3af0a9fc396e0e/pkgs/by-name/aw/aws-c-common/package.nix#L58-L59

…and `lib.meta.availableOn` doesn't care about the availability of dependencies (`aws-sdk-cpp` -> `aws-crt-cpp` -> `aws-c-common`):

```
↪ nix repl --file . --arg crossSystem '(import ./lib).systems.examples.ppc64-elfv1'
Lix 2.94.0-dev
Type :? for help.
Loading installable ''...
Added 23493 variables.
nix-repl> lib.meta.availableOn stdenv.hostPlatform aws-c-common
false

nix-repl> lib.meta.availableOn stdenv.hostPlatform aws-sdk-cpp  
true
```
