From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/nvidia, linuxPackages.nvidia-x11: split proprietary kernel modules, use source-built ICDs, write params via modprobe
Date: Fri, 10 Apr 2026 10:35:36 +0000
Message-ID: <498612.rc3063690622@nixpkgs.nixlore.dev>
In-Reply-To: <498612.rc3063481317@nixpkgs.nixlore.dev>
References: <498612@nixpkgs.nixlore.dev> <498612.rc3063481317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498612#discussion_r3063690622
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/generic.nix b/pkgs/os-specific/linux/nvidia-x11/generic.nix
> @@ -233,15 +213,12 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      jq
>    ]
> -  ++ lib.optionals (!libsOnly) kernel.moduleBuildDependencies;
> -
> -  disallowedReferences = lib.optionals (!libsOnly) [ kernel.dev ];
> +  # NVIDIA has changed the compression format of their driver to zstd since version 530.30.02
> +  # https://forums.developer.nvidia.com/t/linux-solaris-and-freebsd-driver-530-30-02-beta/244406
> +  ++ (if (lib.versionAtLeast version "530") then [ zstd ] else [ which ]);

zstd is not inherited from `libarchive`, but rather comes from `kernel.moduleBuildDependencies`. This issue is a consequence of decoupling the module compilation.
~~I will update the description and squash this commit into the commit that separates the compilation of the kernel module.~~ Done.
