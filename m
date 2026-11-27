From: "n1t3y" <n1t3y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/xray: add extraSettingsFiles option
Date: Fri, 27 Nov 2026 12:51:08 +0000
Message-ID: <562600.rc4719594483@nixpkgs.nixlore.dev>
In-Reply-To: <562600.patch.5fe62cc2d98a@nixpkgs.nixlore.dev>
References: <562600@nixpkgs.nixlore.dev> <562600.patch.5fe62cc2d98a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562600#discussion_r4719594483
X-GitHub-Login: n1t3y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/xray.nix b/nixos/modules/services/networking/xray.nix
> @@ -7,6 +7,76 @@
> [...]
>  
> +let
> +  validFormats = [
> +    "json"
> +    "yaml"
> +    "yml"
> +    "toml"
> +  ];

https://github.com/XTLS/Xray-core/blob/4d0bfb4d0d543f9efa4efcc5301d715c5c6ec768/core/config.go#L82

xray supports `protobuf`/`pb` config format as well, but xray rejects loading more than one config file if any of them is such
