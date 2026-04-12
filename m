From: "Elec3137" <Elec3137@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild-ng: add warning on no updated channels
Date: Sun, 12 Apr 2026 16:20:00 +0000
Message-ID: <508121.rc3069721693@nixpkgs.nixlore.dev>
In-Reply-To: <508121.rc3069716506@nixpkgs.nixlore.dev>
References: <508121@nixpkgs.nixlore.dev> <508121.rc3069716506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508121#discussion_r3069721693
X-GitHub-Login: Elec3137
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
> @@ -709,3 +710,8 @@ def upgrade_channels(all_channels: bool = False, sudo: bool = False) -> None:
>                  check=False,
>                  sudo=sudo,
>              )
> +            channel_updated = True
> +
> +    if not channel_updated:
> +        logger.warning("no channels to update");

slight nitpick: I believe square brackets or parenthesis are used for options rather than curly braces, eg:

> '--upgrade(-all)' flag passed but no channels to update

Is  that okay with you?
