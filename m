From: "mBornand" <mBornand@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] leantime: init with module at 3.6.2
Date: Sat, 07 Feb 2026 20:42:21 +0000
Message-ID: <487681.rc2778049311@nixpkgs.nixlore.dev>
In-Reply-To: <487681.patch.31e4c04a97e5@nixpkgs.nixlore.dev>
References: <487681@nixpkgs.nixlore.dev> <487681.patch.31e4c04a97e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487681#discussion_r2778049311
X-GitHub-Login: mBornand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/leantime.nix b/nixos/modules/services/web-apps/leantime.nix
> @@ -0,0 +1,278 @@
> [...]
> +  config = mkIf cfg.enable {
> +    services.phpfpm.pools.${name} = mkIf (cfg.pool == name) {
> +      user = cfg.user;
> +      group = cfg.group;
> +      phpPackage = leantimePhp;
> +      settings = {
> +        "listen.owner" = "caddy";
> +        "listen.group" = "caddy";

Should probably be `services.caddy.user` and similar for the group. It would probably be also neet to have an option to change this so we can use other proxies.
