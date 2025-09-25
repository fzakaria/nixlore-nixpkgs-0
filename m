From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] cygwin: add as a cross-compilation target, and get hello to build
Date: Thu, 25 Sep 2025 18:55:02 +0000
Message-ID: <444470.rc2380051432@nixpkgs.nixlore.dev>
In-Reply-To: <444470.rc2378771353@nixpkgs.nixlore.dev>
References: <444470@nixpkgs.nixlore.dev> <444470.rc2378771353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444470#discussion_r2380051432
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

I think this is a little confusing because in GCC we have `"$cpu-$vendor-${kernel:+$kernel-}$os"`, but lib.systems is doing `"${cpuName}-${vendor.name}-${kernelName kernel}${optExecFormat}${optAbi}"`.

So our kernel is sometimes the GNU $os and sometimes $kernel.
