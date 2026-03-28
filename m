From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.kernel.configfile: use writeText instead of passAsFile
Date: Sat, 28 Mar 2026 12:08:24 +0000
Message-ID: <498931.rc3004761254@nixpkgs.nixlore.dev>
In-Reply-To: <498931.rc2930350279@nixpkgs.nixlore.dev>
References: <498931@nixpkgs.nixlore.dev> <498931.rc2930350279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498931#discussion_r3004761254
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/generic.nix b/pkgs/os-specific/linux/kernel/generic.nix
> @@ -219,11 +218,13 @@ lib.makeOverridable (
>              ARCH=$kernelArch CROSS_COMPILE=${stdenv.cc.targetPrefix} \
>              $makeFlags
>  
> +        kernelConfigPath="$buildRoot/kernel-config"
> +        echo -n "$kernelConfig" > "$kernelConfigPath"

Should we change to that then?
