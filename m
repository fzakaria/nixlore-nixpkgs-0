From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/p2pool: init module
Date: Thu, 27 Nov 2025 12:29:09 +0000
Message-ID: <427723.rc2568439047@nixpkgs.nixlore.dev>
In-Reply-To: <427723.rc2499633970@nixpkgs.nixlore.dev>
References: <427723@nixpkgs.nixlore.dev> <427723.rc2499633970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427723#discussion_r2568439047
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/p2pool.nix b/nixos/modules/services/networking/p2pool.nix
> @@ -0,0 +1,283 @@
> [...]
> +          --host ${cfg.host} \
> +      ''
> +      + "--loglevel ${toString cfg.logLevel}"
> +      + "${lib.optionalString (cfg.sidechain == "mini") " \\\n --mini"}"
> +      + "${lib.optionalString (cfg.sidechain == "nano") " \\\n --nano"}"
> +      + "${lib.optionalString cfg.socks5.enable " \\\n--socks5 ${cfg.socks5.ip}:${toString cfg.socks5.port}"}"
> +      + "${lib.optionalString (cfg.walletAddress != "") " \\\n--wallet ${cfg.walletAddress}"}"
> +      + lib.optionalString (cfg.extraArgs != [ ]) (lib.strings.concatStringsSep " \\\n" cfg.extraArgs);

I think the expected way is that the program would read the env and it is not send through args. Then it also appears in /proc for other processes to read them, eg top
