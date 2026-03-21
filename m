From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/nvidia, linuxPackages.nvidia-x11: split proprietary kernel modules, use source-built ICDs, write params via modprobe
Date: Sat, 21 Mar 2026 19:36:33 +0000
Message-ID: <498612.rc2970058167@nixpkgs.nixlore.dev>
In-Reply-To: <498612.patch.c7dfcad894b8@nixpkgs.nixlore.dev>
References: <498612@nixpkgs.nixlore.dev> <498612.patch.c7dfcad894b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498612#discussion_r2970058167
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/generic.nix b/pkgs/os-specific/linux/nvidia-x11/generic.nix
> @@ -233,15 +213,13 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    ]
> -  ++ lib.optionals (!libsOnly) kernel.moduleBuildDependencies;
> -
> -  disallowedReferences = lib.optionals (!libsOnly) [ kernel.dev ];
> +  ++ lib.optional (lib.versionOlder version "530") which
> +  # NVIDIA has changed the compression format of their driver to zstd since version 530.30.02
> +  # https://forums.developer.nvidia.com/t/linux-solaris-and-freebsd-driver-530-30-02-beta/244406
> +  ++ lib.optional (lib.versionAtLeast version "530") zstd;

We could simplify this with an if then else
