From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] homebox: 0.25.0 -> 0.26.2
Date: Thu, 02 Jul 2026 09:06:32 +0000
Message-ID: <532071.rc3511798779@nixpkgs.nixlore.dev>
In-Reply-To: <532071.rc3481962134@nixpkgs.nixlore.dev>
References: <532071@nixpkgs.nixlore.dev> <532071.rc3481962134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532071#discussion_r3511798779
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/homebox.nix b/nixos/modules/services/web-apps/homebox.nix
> @@ -109,6 +134,10 @@ in
>          HBOX_DATABASE_DATABASE = "homebox";
>          HBOX_DATABASE_PORT = toString config.services.postgresql.settings.port;
>        })
> +
> +      (mkIf (versionOlder config.system.stateVersion "26.11") {

I thought more that we break existing installations on purpose so they are aware that their API tokens will need to be rotated, but don't force new installations as they don't have any outdated tokens.
