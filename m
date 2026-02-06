From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mediawiki: fix installer when using postgres with unix domain sockets
Date: Fri, 06 Feb 2026 11:30:38 +0000
Message-ID: <481340.rc2773687316@nixpkgs.nixlore.dev>
In-Reply-To: <481340.patch.320ee91c969b@nixpkgs.nixlore.dev>
References: <481340@nixpkgs.nixlore.dev> <481340.patch.320ee91c969b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481340#discussion_r2773687316
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mediawiki.nix b/nixos/modules/services/web-apps/mediawiki.nix
> @@ -743,9 +743,17 @@ in
> [...]
> +              # Lets hack around PHP not being properly typed
> +              # https://phabricator.wikimedia.org/T414884
> +              # TypeError: MediaWiki\Installer\PostgresInstaller::openConnectionToAnyDB(): Argument #2 ($password) must be of type string, null given, called in /nix/store/...-mediawiki-full-1.45.0/share/mediawiki/includes/installer/PostgresInstaller.php on line 120
> +              ''--dbpass "banana"''
> +            else if (cfg.database.passwordFile != null) then
> +              "--dbpassfile ${lib.escapeShellArg cfg.database.passwordFile}"
> +            else
> +              ""

```suggestion
            if (cfg.database.passwordFile != null) then
              "--dbpassfile ${lib.escapeShellArg cfg.database.passwordFile}"
            else if
              (cfg.database.type == "postgres" && lib.hasPrefix "/" dbAddr)
            then
              # Lets hack around PHP not being properly typed
              # https://phabricator.wikimedia.org/T414884
              # TypeError: MediaWiki\Installer\PostgresInstaller::openConnectionToAnyDB(): Argument #2 ($password) must be of type string, null given, called in /nix/store/...-mediawiki-full-1.45.0/share/mediawiki/includes/installer/PostgresInstaller.php on line 120
              ''--dbpass "banana"''
            else ""
```
Very minor nitpick, but by rearranging it like this we wouldn't need to check `passwordFile == null` twice
