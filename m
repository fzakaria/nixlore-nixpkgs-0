From: "dmkhitaryan" <dmkhitaryan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] git: properly skip gettext on musl
Date: Fri, 02 Oct 2026 19:07:06 +0000
Message-ID: <569476.rc4168933538@nixpkgs.nixlore.dev>
In-Reply-To: <569476.rc4168526745@nixpkgs.nixlore.dev>
References: <569476@nixpkgs.nixlore.dev> <569476.rc4168526745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569476#discussion_r4168933538
X-GitHub-Login: dmkhitaryan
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

No, it's in fact not intentional at all, definitely trimmed extra when removing the unconditional lines. Thanks for spotting that. Interesting it still built and ran without any issue on glibc or musl, but I'll put it pack just in case.
