From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.kernel.configfile: use writeText instead of passAsFile
Date: Fri, 13 Mar 2026 10:30:55 +0000
Message-ID: <498931.rc2930350279@nixpkgs.nixlore.dev>
In-Reply-To: <498931.patch.41b1ca532a1f@nixpkgs.nixlore.dev>
References: <498931@nixpkgs.nixlore.dev> <498931.patch.41b1ca532a1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498931#discussion_r2930350279
X-GitHub-Login: Ma27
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

Isn't this prone to exceeding ARG_MAX sooner or later?
