From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] gnat{13, 14, 15, 16}, gprbuild, gprbuild-boot, gnatcoll, gpr2, alire, gnatprove: fix build on aarch64-darwin
Date: Sun, 16 Aug 2026 12:28:03 +0000
Message-ID: <539937.rc3791741552@nixpkgs.nixlore.dev>
In-Reply-To: <539937.rc3734736775@nixpkgs.nixlore.dev>
References: <539937@nixpkgs.nixlore.dev> <539937.rc3734736775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539937#discussion_r3791741552
X-GitHub-Login: sempiternal-aurora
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

I also not sure if this is needed. I created the following patch, which applies after all the darwin patch fixes, and fixes the detection of heap trampolines on macos:
```patch
Ada makes extensive use of nested functions, and gcc by default uses trampolines
to avoid using fat pointers (carry link to parent stack frame along with link to
actual function body). However, executable stack has been disabled on darwin
since version 20 (macOS 11). Thus, make heap trampolines unconditionally used on
darwin as we only support macOS version 13+
--- a/gcc/config.gcc
+++ b/gcc/config.gcc
@@ -1177,13 +1177,13 @@ esac
 # Figure out if we need to enable heap trampolines
 # and variadic functions handling.
 case ${target} in
-aarch64*-*-darwin2*)
+aarch64*-*-darwin* | arm64*-*-darwin*)
   # This applies to arm64 Darwin variadic funtions.
   tm_defines="$tm_defines STACK_USE_CUMULATIVE_ARGS_INIT=1"
   # Executable stack is forbidden.
   tm_defines="$tm_defines HEAP_TRAMPOLINES_INIT=1"
   ;;
-*-*-darwin2*)
+*-*-darwin*)
   tm_defines="$tm_defines STACK_USE_CUMULATIVE_ARGS_INIT=0"
   # Currently, we do this for macOS 11 and above.
   tm_defines="$tm_defines HEAP_TRAMPOLINES_INIT=1"
   ```
