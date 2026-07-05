From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/immich: add warning for unequal user for immich and postgres
Date: Sun, 05 Jul 2026 20:16:45 +0000
Message-ID: <526259.rc3525569677@nixpkgs.nixlore.dev>
In-Reply-To: <526259.patch.dffc7efe71fc@nixpkgs.nixlore.dev>
References: <526259@nixpkgs.nixlore.dev> <526259.patch.dffc7efe71fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526259#discussion_r3525569677
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/immich.nix b/nixos/modules/services/web-apps/immich.nix
> @@ -278,6 +278,16 @@ in
>        }
>      ];
>  
> +    warnings =
> +      [ ]
> +      ++ lib.optionals (cfg.user != cfg.database.user) [
> +        ''
> +          `config.services.immich.user` != `config.services.immich.database.user`: There will be likely a postgres error.

I don't like the wording of this. I would rather formulate it like:

You configured a different user for immich and it's database which is not well supported and you'll very likely will run into issues!
