From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.asus-ec-sensors: install module through modules_install
Date: Fri, 13 Nov 2026 03:35:47 +0000
Message-ID: <587487.rc4559362003@nixpkgs.nixlore.dev>
In-Reply-To: <587487.patch.2f95dfa7ae42@nixpkgs.nixlore.dev>
References: <587487@nixpkgs.nixlore.dev> <587487.patch.2f95dfa7ae42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587487#discussion_r4559362003
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/asus-ec-sensors/default.nix b/pkgs/os-specific/linux/asus-ec-sensors/default.nix
> @@ -23,13 +26,21 @@ stdenv.mkDerivation rec {
> [...]
> +    "INSTALL_MOD_PATH=${placeholder "out"}"
> +    "INSTALL_MOD_DIR=kernel/drivers/hwmon"
>    ];
>  
> -  installPhase = ''
> -    install asus-ec-sensors.ko -Dm444 -t ${placeholder "out"}/lib/modules/${kernel.modDirVersion}/kernel/drivers/hwmon
> -  '';
> +  buildPhase = "make -C ${KDIR} M=/build/source modules";

```suggestion
```
