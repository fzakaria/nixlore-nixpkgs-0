From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mediawiki: fix installer when using postgres with unix domain sockets
Date: Thu, 05 Feb 2026 16:38:59 +0000
Message-ID: <481340.rc2770112173@nixpkgs.nixlore.dev>
In-Reply-To: <481340.rc2702557210@nixpkgs.nixlore.dev>
References: <481340@nixpkgs.nixlore.dev> <481340.rc2702557210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481340#discussion_r2770112173
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mediawiki.nix b/nixos/modules/services/web-apps/mediawiki.nix
> @@ -743,9 +743,21 @@ in
> [...]
> -            optionalString (
> -              cfg.database.passwordFile != null
> -            ) "--dbpassfile ${lib.escapeShellArg cfg.database.passwordFile}"
> +            if
> +              (
> +                cfg.database.passwordFile == null
> +                && cfg.database.type == "postgres"
> +                && cfg.database.dbserver == "/run/postgresql"

> And just to clarify, there doesn't seem to exist a `dbserver` option in `mediawiki.database`:

I think I invented that from the args 😅
