From: "Patryk27" <Patryk27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mediawiki: fix installer when using postgres with unix domain sockets
Date: Sat, 24 Jan 2026 12:47:33 +0000
Message-ID: <481340.rc2724112583@nixpkgs.nixlore.dev>
In-Reply-To: <481340.rc2702557210@nixpkgs.nixlore.dev>
References: <481340@nixpkgs.nixlore.dev> <481340.rc2702557210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481340#discussion_r2724112583
X-GitHub-Login: Patryk27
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

> Attempting to run the postgres test off this PR also fails with an eval error because of this.

+1

I was reviewing https://github.com/NixOS/nixpkgs/pull/479835, saw it fails to build (fails on master as well), and decided to try with this pull request applied on top of it -- then it fails at eval-time:

```
       error: attribute 'dbserver' missing
       at /home/pwy/x/nixpkgs/nixos/modules/services/web-apps/mediawiki.nix:750:20:
          749|                 && cfg.database.type == "postgres"
          750|                 && cfg.database.dbserver == "/run/postgresql"
             |                    ^
          751|               )
```
