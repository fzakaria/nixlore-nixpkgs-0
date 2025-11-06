From: "govindsi" <govindsi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.morse-driver: init at 1.16.4
Date: Thu, 06 Nov 2025 03:16:52 +0000
Message-ID: <458358.rc2497018000@nixpkgs.nixlore.dev>
In-Reply-To: <458358.rc2491654649@nixpkgs.nixlore.dev>
References: <458358@nixpkgs.nixlore.dev> <458358.rc2491654649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458358#discussion_r2497018000
X-GitHub-Login: govindsi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/morse-driver/default.nix b/pkgs/os-specific/linux/morse-driver/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +  ]
> +  ++ lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
> +    "CROSS_COMPILE=${stdenv.cc.targetPrefix}"
> +  ];
> +
> +  installPhase = ''
> +    mkdir -p "$out/lib/modules/${kernel.modDirVersion}/kernel/net/wireless/"
> +    find . -name "*.ko" -exec cp {} $out/lib/modules/${kernel.modDirVersion}/kernel/net/wireless/ \;

fixed with https://github.com/NixOS/nixpkgs/pull/458358/commits/85b080e4b5eb9ce52fa3241490fe5f7e2891fb20
