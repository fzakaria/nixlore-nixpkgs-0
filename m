From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/p2pool: init module
Date: Mon, 28 Jul 2025 09:21:59 +0000
Message-ID: <427723.rc2235527934@nixpkgs.nixlore.dev>
In-Reply-To: <427723.patch.9a0604e2c4c2@nixpkgs.nixlore.dev>
References: <427723@nixpkgs.nixlore.dev> <427723.patch.9a0604e2c4c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427723#discussion_r2235527934
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/p2pool.nix b/nixos/modules/services/networking/p2pool.nix
> @@ -0,0 +1,212 @@
> [...]
> +        + "${if cfg.mini then " \\\n --mini" else ""}"
> +        + "${
> +          if cfg.socks5.enable then
> +            " \\\n--socks5 ${cfg.socks5.ip}:${builtins.toString cfg.socks5.port}"
> +          else
> +            ""
> +        }"
> +        + "${if (cfg.walletAddress != "") then " \\\n--wallet ${cfg.walletAddress}" else ""}";

Using `lib.optionalString`s is cleaner, please do that :)
