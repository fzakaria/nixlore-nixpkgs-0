From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: read system config from /etc on Darwin
Date: Mon, 12 Oct 2026 19:54:42 +0000
Message-ID: <571580.rc4251810285@nixpkgs.nixlore.dev>
In-Reply-To: <571580.patch.b57a95aba11e@nixpkgs.nixlore.dev>
References: <571580@nixpkgs.nixlore.dev> <571580.patch.b57a95aba11e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571580#discussion_r4251810285
X-GitHub-Login: me-and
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

This link appears to require a login. I'd expect any Git documentation to be publicly available, either in the Git source code itself or on the Git mailing lists, so I'd like this link to be one that's accessible without needing to sign up for an account.
