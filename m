From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.gbinder-python: 1.1.2 -> 1.3.0, waydroid: 1.5.4 -> 1.6.1, nixos/waydroid: fix systemd service
Date: Thu, 01 Jan 2026 08:24:02 +0000
Message-ID: <475786.rc2656169778@nixpkgs.nixlore.dev>
In-Reply-To: <475786.patch.31a124fd7227@nixpkgs.nixlore.dev>
References: <475786@nixpkgs.nixlore.dev> <475786.patch.31a124fd7227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475786#discussion_r2656169778
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/waydroid/package.nix b/pkgs/by-name/wa/waydroid/package.nix
> @@ -63,14 +54,11 @@ python3Packages.buildPythonApplication rec {
> [...]
> -  ];
> -  postInstall = lib.optionalString withNftables ''
> -    substituteInPlace $out/lib/waydroid/data/scripts/waydroid-net.sh \
> -      --replace-fail 'LXC_USE_NFT="false"' 'LXC_USE_NFT="true"'
> -  '';
> +    "SYSCONFDIR=${placeholder "out"}/etc"
> +  ]
> +  ++ (lib.optional withNftables "USE_NFTABLES=1");

```suggestion
  ++ lib.optional withNftables "USE_NFTABLES=1";
```

###### Not required for approval.  Accept or dismiss at your own discretion. (See also https://github.com/NixOS/nixpkgs/issues/387072)
