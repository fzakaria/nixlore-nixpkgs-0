From: "81reap" <81reap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: read system config from /etc on Darwin
Date: Tue, 13 Oct 2026 06:32:02 +0000
Message-ID: <571580.rc4255438057@nixpkgs.nixlore.dev>
In-Reply-To: <571580.rc4251810285@nixpkgs.nixlore.dev>
References: <571580@nixpkgs.nixlore.dev> <571580.rc4251810285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571580#discussion_r4255438057
X-GitHub-Login: 81reap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git/package.nix b/pkgs/by-name/gi/git/package.nix
> @@ -469,7 +484,9 @@ stdenv.mkDerivation (finalAttrs: {
>        ''
>    )
>    + lib.optionalString osxkeychainSupport ''
> -    # enable git-credential-osxkeychain on darwin if desired (default)
> +    # git reads only /etc/gitconfig, so these defaults take effect when it
> +    # includes them, as git's maintainers recommend for distributor defaults:
> +    # https://patchwork.kernel.org/comment/22455375/

updated
