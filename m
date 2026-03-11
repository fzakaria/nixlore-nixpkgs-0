From: "Titaniumtown" <Titaniumtown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/p2pool: init module
Date: Wed, 11 Mar 2026 15:12:42 +0000
Message-ID: <427723.rc2919054771@nixpkgs.nixlore.dev>
In-Reply-To: <427723.patch.9a0604e2c4c2@nixpkgs.nixlore.dev>
References: <427723@nixpkgs.nixlore.dev> <427723.patch.9a0604e2c4c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427723#discussion_r2919054771
X-GitHub-Login: Titaniumtown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/p2pool.nix b/nixos/modules/services/networking/p2pool.nix
> @@ -0,0 +1,280 @@
> [...]
> +          --host ${cfg.host} \
> +      ''
> +      + "--loglevel ${toString cfg.logLevel}"
> +      + "${lib.optionalString (cfg.sidechain == "mini") " \\\n --mini"}"
> +      + "${lib.optionalString (cfg.sidechain == "nano") " \\\n --nano"}"
> +      + "${lib.optionalString cfg.socks5.enable " \\\n--socks5 ${cfg.socks5.ip}:${toString cfg.socks5.port}"}"
> +      + "${lib.optionalString (cfg.walletAddress != "") " \\\n--wallet ${cfg.walletAddress}"}"
> +      + lib.optionalString (cfg.extraArgs != [ ]) (lib.strings.concatStringsSep " \\\n" cfg.extraArgs);

```suggestion
      + lib.optionalString (cfg.extraArgs != [ ]) (" \\\n" + lib.strings.concatStringsSep " \\\n" cfg.extraArgs);
```
Currently this doesn't add a space between the wallet address and whatever is in extraArgs!
