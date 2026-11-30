From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/58] linuxPackages: add kernelModuleInstallHook, apply hook to appropriate packages
Date: Mon, 30 Nov 2026 12:07:41 +0000
Message-ID: <578004.rc4738922522@nixpkgs.nixlore.dev>
In-Reply-To: <578004.rc4463631149@nixpkgs.nixlore.dev>
References: <578004@nixpkgs.nixlore.dev> <578004.rc4463631149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578004#discussion_r4738922522
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/it87/default.nix b/pkgs/os-specific/linux/it87/default.nix
> @@ -31,9 +32,10 @@ stdenv.mkDerivation rec {
>    makeFlags = kernelModuleMakeFlags ++ [
>      "TARGET=${kernel.modDirVersion}"
>      "KERNEL_MODULES=${kernel.dev}/lib/modules/${kernel.modDirVersion}"
> -    "MODDESTDIR=$(out)/lib/modules/${kernel.modDirVersion}/kernel/drivers/hwmon"
>    ];
>  
> +  kernelModuleInstallDir = "kernel/drivers/hwmon";

This PR tries to be file for file equivalent of the state before the PR and therefore I use the same directory. 

So this was already broken before and should be fixed in another PR, as individual package fixes would blow up the scope of this one.

If the override/breakage is caused by this PR, I will have a look and make sure the paths are exactly the same as before.
