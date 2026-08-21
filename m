From: "zinzilulo" <zinzilulo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] gnat{13, 14, 15, 16}, gprbuild, gprbuild-boot, gnatcoll, gpr2, alire, gnatprove: fix build on aarch64-darwin
Date: Fri, 21 Aug 2026 04:51:19 +0000
Message-ID: <539937.rc3827347605@nixpkgs.nixlore.dev>
In-Reply-To: <539937.rc3734736775@nixpkgs.nixlore.dev>
References: <539937@nixpkgs.nixlore.dev> <539937.rc3734736775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539937#discussion_r3827347605
X-GitHub-Login: zinzilulo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/default.nix b/pkgs/development/compilers/gcc/default.nix
> @@ -326,11 +326,13 @@ pipe
> [...]
> -      ];
> +      configurePlatforms =
> +        lib.optional (!(targetPlatform.isDarwin && targetPlatform.isAarch64 && langAda))
> +          [
> +            "build"
> +            "host"
> +            "target"
> +          ];

> I also not sure if this is needed. I created the following patch, which applies after all the darwin patch fixes, and fixes the detection of heap trampolines on macos:
> 
> ```diff
> Ada makes extensive use of nested functions, and gcc by default uses trampolines
> to avoid using fat pointers (carry link to parent stack frame along with link to
> actual function body). However, executable stack has been disabled on darwin
> since version 20 (macOS 11). Thus, make heap trampolines unconditionally used on
> darwin as we only support macOS version 13+
> --- a/gcc/config.gcc
> +++ b/gcc/config.gcc
> @@ -1177,13 +1177,13 @@ esac
>  # Figure out if we need to enable heap trampolines
>  # and variadic functions handling.
>  case ${target} in
> -aarch64*-*-darwin2*)
> +aarch64*-*-darwin* | arm64*-*-darwin*)
>    # This applies to arm64 Darwin variadic funtions.
>    tm_defines="$tm_defines STACK_USE_CUMULATIVE_ARGS_INIT=1"
>    # Executable stack is forbidden.
>    tm_defines="$tm_defines HEAP_TRAMPOLINES_INIT=1"
>    ;;
> -*-*-darwin2*)
> +*-*-darwin*)
>    tm_defines="$tm_defines STACK_USE_CUMULATIVE_ARGS_INIT=0"
>    # Currently, we do this for macOS 11 and above.
>    tm_defines="$tm_defines HEAP_TRAMPOLINES_INIT=1"
> ```

I was hesitant to patch `config.gcc` because I worried that patching the rest of the packages would be too cumbersome as upstream hardcodes the target triple in many places. I used this patch and patched the knowledge base as well in the newer version, and now the compiler and linker work correctly.
