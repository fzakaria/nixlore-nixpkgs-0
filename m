From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove pre-21.05 migration code
Date: Fri, 14 Nov 2025 07:18:04 +0000
Message-ID: <454396.rc2526093432@nixpkgs.nixlore.dev>
In-Reply-To: <454396.patch.04c7c6d747d1@nixpkgs.nixlore.dev>
References: <454396@nixpkgs.nixlore.dev> <454396.patch.04c7c6d747d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454396#discussion_r2526093432
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/deluge.nix b/nixos/modules/services/torrent/deluge.nix
> @@ -187,19 +187,7 @@ in
> [...]
> -        # using NixOS older than 20.09 receives that error when they upgrade
> -        # and is forced to make an intentional choice to switch to deluge-2_x.
> -        # That might be slightly inconvenient but there is no path to
> -        # downgrade from 2.x to 1.x so NixOS should not automatically perform
> -        # this state migration.
> -        pkgs.deluge-1_x
> -    );
> +    services.deluge.package = lib.mkDefault pkgs.deluge-2_x;

I don't know how I feel about this, but the old way was particularly stupid. Can we make an assertion/throw instead?
