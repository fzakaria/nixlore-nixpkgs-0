From: "LRFLEW" <LRFLEW@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/terraria: add package option
Date: Thu, 05 Feb 2026 08:33:19 +0000
Message-ID: <487125.rc2767732388@nixpkgs.nixlore.dev>
In-Reply-To: <487125.rc2767617963@nixpkgs.nixlore.dev>
References: <487125@nixpkgs.nixlore.dev> <487125.rc2767617963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487125#discussion_r2767732388
X-GitHub-Login: LRFLEW
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/terraria.nix b/nixos/modules/services/games/terraria.nix
> @@ -151,6 +151,8 @@ in
>          example = "/srv/terraria";
>          description = "Path to variable state data directory for terraria.";
>        };
> +
> +      package = lib.mkPackageOption pkgs "terraria-server" { };

That's a good point. I had only put it at the end because it seemed like the options were listed in the order they were added (eg. the `dataDir` was at the bottom, when I usually see that up closer to the top), but putting it after `enable` makes a lot of sense.

I also went ahead and adjusted the definition of the `package` option so that the description text is a little better.
