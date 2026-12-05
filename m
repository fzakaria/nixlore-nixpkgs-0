From: "fkobi" <fkobi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] p2pool: add whitespace before extraArgs
Date: Sat, 05 Dec 2026 10:56:10 +0000
Message-ID: <590925.rc4810603027@nixpkgs.nixlore.dev>
In-Reply-To: <590925.rc4810585790@nixpkgs.nixlore.dev>
References: <590925@nixpkgs.nixlore.dev> <590925.rc4810585790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590925#discussion_r4810603027
X-GitHub-Login: fkobi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/p2pool.nix b/nixos/modules/services/networking/p2pool.nix
> @@ -192,15 +192,17 @@ in
>        + "${lib.optionalString (cfg.sidechain == "nano") " \\\n --nano"}"
>        + "${lib.optionalString cfg.socks5.enable " \\\n--socks5 ${cfg.socks5.ip}:${toString cfg.socks5.port}"}"
>        + "${lib.optionalString (cfg.walletAddress != "") " \\\n--wallet ${cfg.walletAddress}"}"
> -      + lib.optionalString (cfg.extraArgs != [ ]) (lib.strings.concatStringsSep " \\\n" cfg.extraArgs);
> +      + lib.optionalString (cfg.extraArgs != [ ]) (
> +        " \\\n" + lib.strings.concatStringsSep " \\\n" cfg.extraArgs

like that?
```nix
lib.optionalString (cfg.extraArgs != [ ]) (
  lib.strings.concatStringsSep " \\\n" ([ "" ] ++ cfg.extraArgs)
)
```
