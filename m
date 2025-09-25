From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] cygwin: add as a cross-compilation target, and get hello to build
Date: Thu, 25 Sep 2025 18:44:01 +0000
Message-ID: <444470.rc2380027315@nixpkgs.nixlore.dev>
In-Reply-To: <444470.rc2378771353@nixpkgs.nixlore.dev>
References: <444470@nixpkgs.nixlore.dev> <444470.rc2378771353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444470#discussion_r2380027315
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/inspect.nix b/lib/systems/inspect.nix
> @@ -337,8 +337,7 @@ rec {
>        kernel = kernels.windows;
>      };
>      isCygwin = {
> -      kernel = kernels.windows;
> -      abi = abis.cygnus;
> +      kernel = kernels.cygwin;

If I understand correctly, -pc-cygwin is the original GCC name for the platform.  -pc-windows-* were added to LLVM in ~2014: https://github.com/llvm/llvm-project/commit/edbdd2e5df8b59dac8ae5f45059407f8a79850d6.

Here's a discussion from 2023 about adding it to GCC config.sub: https://lists.gnu.org/archive/html/config-patches/2023-09/msg00052.html, but it doesn't look like it happened.
