From: "vpayno" <vpayno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.ajantv2: install module through modules_install
Date: Fri, 13 Nov 2026 04:33:37 +0000
Message-ID: <587470.rc4559684670@nixpkgs.nixlore.dev>
In-Reply-To: <587470.rc4559628273@nixpkgs.nixlore.dev>
References: <587470@nixpkgs.nixlore.dev> <587470.rc4559628273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587470#discussion_r4559684670
X-GitHub-Login: vpayno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/ajantv2/default.nix b/pkgs/os-specific/linux/ajantv2/default.nix
> @@ -21,22 +24,26 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    nativeBuildInputs = kernel.moduleBuildDependencies;
>  
> -  makeFlags = kernelModuleMakeFlags;
> +  makeFlags = kernelModuleMakeFlags ++ [
> +    "KVER=${kernel.modDirVersion}"

did you mean `KDIR`?
