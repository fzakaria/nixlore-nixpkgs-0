From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.ddcci-driver: Use kernel make rules
Date: Thu, 22 Oct 2026 08:19:24 +0000
Message-ID: <577222.rc4346058541@nixpkgs.nixlore.dev>
In-Reply-To: <577222.patch.375bf13d0c38@nixpkgs.nixlore.dev>
References: <577222@nixpkgs.nixlore.dev> <577222.patch.375bf13d0c38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577222#discussion_r4346058541
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/ddcci/default.nix b/pkgs/os-specific/linux/ddcci/default.nix
> @@ -22,26 +25,35 @@ stdenv.mkDerivation rec {
> [...]
> -    "KVER=${kernel.modDirVersion}"
> -    "KERNEL_MODLIB=$(out)/lib/modules/${kernel.modDirVersion}"
> -    "INCLUDEDIR=$(out)/include"
> +    "KERNELRELEASE=${kernel.modDirVersion}"
> +  ];
> +
> +  installFlags = [
> +    "DEPMOD=true"

Don't need this anymore, right?
