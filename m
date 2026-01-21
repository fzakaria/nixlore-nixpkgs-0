From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: allow deploying closures
Date: Wed, 21 Jan 2026 22:24:23 +0000
Message-ID: <482430.rc2714568524@nixpkgs.nixlore.dev>
In-Reply-To: <482430.patch.978a08c88fbd@nixpkgs.nixlore.dev>
References: <482430@nixpkgs.nixlore.dev> <482430.patch.978a08c88fbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482430#discussion_r2714568524
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/services.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/services.py
> @@ -297,6 +297,15 @@ def build_and_activate_system(
>              target_host=target_host,
>              profile=profile,
>          )
> +    elif args.store_path:

Not that this matters too much because of the flags parsing, but I would prefer to check this condition first and them check for `--rollout` next.
