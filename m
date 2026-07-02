From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] homebox: 0.25.0 -> 0.26.2
Date: Thu, 02 Jul 2026 18:23:43 +0000
Message-ID: <532071.rc3515302310@nixpkgs.nixlore.dev>
In-Reply-To: <532071.rc3481962134@nixpkgs.nixlore.dev>
References: <532071@nixpkgs.nixlore.dev> <532071.rc3481962134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532071#discussion_r3515302310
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

Looking at the docs it looks like this version introduces API keys (which is different than my original understanding). So existing installations won't be affected as they didn't exist before. With that updated understanding do you feel differently about when/where we should force users to provide their own pepper? I'm about to do some work on this PR but your feedback when available shouldn't negatively impact that work, just LMK.
