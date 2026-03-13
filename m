From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.kernel.configfile: use writeText instead of passAsFile
Date: Fri, 13 Mar 2026 11:17:43 +0000
Message-ID: <498931.rc2930565614@nixpkgs.nixlore.dev>
In-Reply-To: <498931.rc2930350279@nixpkgs.nixlore.dev>
References: <498931@nixpkgs.nixlore.dev> <498931.rc2930350279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498931#discussion_r2930565614
X-GitHub-Login: SFrijters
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

I thought I had done a test for this, passing a 1GB string around builders, but that test wasn't quite the same as this case, so you're right. Using `builtins.toFile` instead.
