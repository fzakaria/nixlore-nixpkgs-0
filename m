From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/crowdsec: init module
Date: Wed, 27 Aug 2025 15:14:00 +0000
Message-ID: <437310.rc2304296268@nixpkgs.nixlore.dev>
In-Reply-To: <437310.patch.a2c6b5e6af20@nixpkgs.nixlore.dev>
References: <437310@nixpkgs.nixlore.dev> <437310.patch.a2c6b5e6af20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437310#discussion_r2304296268
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/crowdsec.nix b/nixos/modules/services/security/crowdsec.nix
> @@ -0,0 +1,959 @@
> [...]
> +                localParsersS01ParseDir
> +                localParsersS02EnrichDir
> +                localContextsDir
> +                notificationsDir
> +                pluginDir
> +              ]
> +          )
> +          // builtins.listToAttrs (

I _suspect_ it may be simpler (and more robust) to use `mkMerge` in this `systemd.tmpfiles.settings` definition, instead of using `//` updates.

One case `mkMerge` handles better is when the same attrname is defined by both sides. `//` would simply shadow the LHS with the RHS's value, while `mkMerge` would merge the two definitions (or throw a sane error if that's not possible).
