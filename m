From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] git: properly skip gettext on musl
Date: Fri, 02 Oct 2026 18:15:57 +0000
Message-ID: <569476.rc4168526745@nixpkgs.nixlore.dev>
In-Reply-To: <569476.patch.3c6687c88905@nixpkgs.nixlore.dev>
References: <569476@nixpkgs.nixlore.dev> <569476.patch.3c6687c88905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569476#discussion_r4168526745
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git/package.nix b/pkgs/by-name/gi/git/package.nix
> @@ -149,30 +146,32 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  # (Pull only on glibc)
> +
> +  postPatch =
> +    lib.optionalString (!stdenv.hostPlatform.isMusl) ''
> +      substituteInPlace git-sh-i18n.sh \
>          --subst-var-by gettext ${gettext}
> -    substituteInPlace contrib/credential/libsecret/Makefile \
> -        --replace-fail 'pkg-config' "$PKG_CONFIG"

Is removing these two lines intentional? It doesn't seem obviously related to the changes here.
