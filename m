From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mediawiki: fix installer when using postgres with unix domain sockets
Date: Sun, 18 Jan 2026 16:42:37 +0000
Message-ID: <481340.rc2702557210@nixpkgs.nixlore.dev>
In-Reply-To: <481340.patch.320ee91c969b@nixpkgs.nixlore.dev>
References: <481340@nixpkgs.nixlore.dev> <481340.patch.320ee91c969b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481340#discussion_r2702557210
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

Does the `dbserver` line need to be here? `cfg.database.dbserver` isn't an attr, and `dbAddr` is always a socket path for postgres:
https://github.com/NixOS/nixpkgs/blob/57416db86a5f6754e8ac233aeee0958e3b1d6721/nixos/modules/services/web-apps/mediawiki.nix#L111-L119
