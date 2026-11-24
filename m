From: "81reap" <81reap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: read system config from /etc on Darwin
Date: Tue, 24 Nov 2026 16:40:27 +0000
Message-ID: <571580.rc4683319429@nixpkgs.nixlore.dev>
In-Reply-To: <571580.rc4679838194@nixpkgs.nixlore.dev>
References: <571580@nixpkgs.nixlore.dev> <571580.rc4679838194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571580#discussion_r4683319429
X-GitHub-Login: 81reap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git/package.nix b/pkgs/by-name/gi/git/package.nix
> @@ -470,11 +474,15 @@ stdenv.mkDerivation (finalAttrs: {
>        ''
>    )
>    + lib.optionalString osxkeychainSupport ''
> -    # enable git-credential-osxkeychain on darwin if desired (default)
> +    # git reads this file as its system config. It sets the keychain default
> +    # and then includes /etc/gitconfig, so settings there override it.
> +    # git ignores the include if /etc/gitconfig does not exist.

simplified comment
