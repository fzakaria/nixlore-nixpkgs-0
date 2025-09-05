From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgsLLVM.linuxPackages: kernel module fixes
Date: Fri, 05 Sep 2025 17:10:32 +0000
Message-ID: <440075.rc2325632934@nixpkgs.nixlore.dev>
In-Reply-To: <440075.patch.df4ee604e88c@nixpkgs.nixlore.dev>
References: <440075@nixpkgs.nixlore.dev> <440075.patch.df4ee604e88c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440075#discussion_r2325632934
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/open.nix b/pkgs/os-specific/linux/nvidia-x11/open.nix
> @@ -26,18 +26,23 @@ stdenv.mkDerivation (
> [...]
> +        "SYSOUT=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
> +        "MODLIB=$(out)/lib/modules/${kernel.modDirVersion}"
> +        "DATE="
> +        {
> +          aarch64-linux = "TARGET_ARCH=aarch64";
> +          x86_64-linux = "TARGET_ARCH=x86_64";
> +        }
> +        .${stdenv.hostPlatform.system}

Why not `TARGET_ARCH=${stdenv.hostPlaform.parsed.cpu.name}`?
