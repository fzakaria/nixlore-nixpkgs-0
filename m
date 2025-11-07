From: "JacoMalan1" <JacoMalan1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/p2pool: init module
Date: Fri, 07 Nov 2025 08:44:29 +0000
Message-ID: <427723.rc2502164521@nixpkgs.nixlore.dev>
In-Reply-To: <427723.rc2499633970@nixpkgs.nixlore.dev>
References: <427723@nixpkgs.nixlore.dev> <427723.rc2499633970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427723#discussion_r2502164521
X-GitHub-Login: JacoMalan1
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

@SuperSandro2000 The escapeSystemdExecArgs function replaces `$` with `$$` which negates the utility of the `environmentFile` option. Is there a different way I should be handling the Environment Substitution?
