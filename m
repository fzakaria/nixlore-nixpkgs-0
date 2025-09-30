From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/homebox: update module
Date: Tue, 30 Sep 2025 13:47:17 +0000
Message-ID: <436651.rc2391557972@nixpkgs.nixlore.dev>
In-Reply-To: <436651.patch.91352f2f836d@nixpkgs.nixlore.dev>
References: <436651@nixpkgs.nixlore.dev> <436651.patch.91352f2f836d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436651#discussion_r2391557972
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/homebox.nix b/nixos/modules/services/web-apps/homebox.nix
> @@ -47,30 +59,41 @@ in
> [...]
> +    ];
> +    users.users.${cfg.user} = {
>        isSystemUser = true;
> -      group = "homebox";
> +      group = cfg.group;
>      };
> -    users.groups.homebox = { };
> +    users.groups.${cfg.group} = { };

This should only be defined if they are the default `user`/`group` values (i.e: use `lib.mkIf`).
