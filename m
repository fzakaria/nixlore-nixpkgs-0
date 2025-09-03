From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtl8852cu: init at `15788c8`
Date: Wed, 03 Sep 2025 17:43:51 +0000
Message-ID: <439899.rc2319729596@nixpkgs.nixlore.dev>
In-Reply-To: <439899.patch.0af2992063ea@nixpkgs.nixlore.dev>
References: <439899@nixpkgs.nixlore.dev> <439899.patch.0af2992063ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439899#discussion_r2319729596
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/rtl8852cu/default.nix b/pkgs/os-specific/linux/rtl8852cu/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +  ]
> +  ++ lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
> +    "CROSS_COMPILE=${stdenv.cc.targetPrefix}"
> +  ];
> +
> +  preInstall = ''
> +    mkdir -p "$out/lib/modules/${kernel.modDirVersion}/kernel/net/wireless/"
> +    mkdir -p "$out/usr/lib/systemd/system-sleep"

$out/usr doesn't look right…
