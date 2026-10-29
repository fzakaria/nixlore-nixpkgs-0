From: "Svenum" <Svenum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pelican-panel: init, nixos/tests/pelican-panel: init, nixos/pelican-wings: init, pelican-panel: init at 1.0.0-rc.2, pelican-wings: init at 1.0.0-rc.1
Date: Thu, 29 Oct 2026 09:33:31 +0000
Message-ID: <524420.rc4410700923@nixpkgs.nixlore.dev>
In-Reply-To: <524420.rc4394054633@nixpkgs.nixlore.dev>
References: <524420@nixpkgs.nixlore.dev> <524420.rc4394054633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524420#discussion_r4410700923
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/pelican-panel.nix b/nixos/modules/services/misc/pelican-panel.nix
> @@ -0,0 +1,348 @@
> [...]
> +
> +  autoConfig = {
> +    APP_DEBUG = false;
> +    APP_ENV = "production";
> +    APP_INSTALLED = true;
> +    APP_URL = cfg.domain;
> +
> +    DB_DATABASE = "panel";

Sorry, I wasn't precise enough.
Why is the database called "panel". With the postgres module you cannnot ensure another user to a database.
The user has to have the same name.
So:
User "pelican" can access the DB "pelican" not the DB "panel"
