From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchurl: enable strictDeps, rework mirrorsFile
Date: Tue, 08 Sep 2026 08:11:34 +0000
Message-ID: <552662.rc3955734089@nixpkgs.nixlore.dev>
In-Reply-To: <552662.rc3940323148@nixpkgs.nixlore.dev>
References: <552662@nixpkgs.nixlore.dev> <552662.rc3940323148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552662#discussion_r3955734089
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchurl/builder.sh b/pkgs/build-support/fetchurl/builder.sh
> @@ -125,34 +129,61 @@ tryHashedMirrors() {
> [...]
> +
> +        # Allow command-line override by setting NIX_MIRRORS_$site.
> +        # This is a string we should split, not an array,
> +        # so we don't need arrName here.
> +        varName="NIX_MIRRORS_${site}"
> +        if test -n "${!varName}"; then
> +            IFS=' ' read -r -a mirrorUrls <<< "${!varName}"
> +        fi

I confirmed that the `source-stdenv.sh` and `$stdenv/setup` does source the setup hooks even when `builder` is passed to `stdenv.mkDerivation`.

https://github.com/NixOS/nixpkgs/blob/fea908fde99e4dc812e973459875a082c72523f4/pkgs/stdenv/generic/setup.sh#L835-L891
