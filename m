From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mediawiki: fix installer when using postgres with unix domain sockets
Date: Sun, 18 Jan 2026 19:23:43 +0000
Message-ID: <481340.rc2702661502@nixpkgs.nixlore.dev>
In-Reply-To: <481340.rc2702557210@nixpkgs.nixlore.dev>
References: <481340@nixpkgs.nixlore.dev> <481340.rc2702557210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481340#discussion_r2702661502
X-GitHub-Login: maevii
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

I think the type checking should handle that, `socket` has to be an absolute path:
https://github.com/NixOS/nixpkgs/blob/72ac591e737060deab2b86d6952babd1f896d7c5/nixos/modules/services/web-apps/mediawiki.nix#L450-L451

Wouldn't hurt to include it though, but in that case something like `lib.hasPrefix "/" dbAddr` would be better I think.

And just to clarify, there doesn't seem to exist a `dbserver` option in `mediawiki.database`:
https://search.nixos.org/options?channel=unstable&query=mediawiki.database

Attempting to run the postgres test off this PR also fails with an eval error because of this.
