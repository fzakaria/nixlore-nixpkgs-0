From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] homebox: 0.25.0 -> 0.26.2
Date: Fri, 26 Jun 2026 20:41:27 +0000
Message-ID: <532071.rc3484012375@nixpkgs.nixlore.dev>
In-Reply-To: <532071.rc3481962134@nixpkgs.nixlore.dev>
References: <532071@nixpkgs.nixlore.dev> <532071.rc3481962134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532071#discussion_r3484012375
X-GitHub-Login: tebriel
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

Oh I thought we wanted to only generate the file for people with existing installations since they would break until they set the value. The idea was a more seamless upgrade for homebox users, right?
