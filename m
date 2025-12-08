From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faust: 2.79.3 -> 2.81.10
Date: Mon, 08 Dec 2025 22:56:24 +0000
Message-ID: <444337.rc2600418933@nixpkgs.nixlore.dev>
In-Reply-To: <444337.patch.b5b7dd616506@nixpkgs.nixlore.dev>
References: <444337@nixpkgs.nixlore.dev> <444337.patch.b5b7dd616506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444337#discussion_r2600418933
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/faust2/package.nix b/pkgs/by-name/fa/faust2/package.nix
> @@ -81,12 +83,27 @@ let
> [...]
> -          --replace 'mkdir -p $@ && cd $@ && ar -x ../../$<' 'mkdir -p $@ && cd $@ && ar -x ../source/build/lib/libfaust.a && cd ../source/build/'
> -        substituteInPlace Make.llvm.static \
> -          --replace 'rm -rf $(TMP)' ' ' \
> -          --replace-fail "ar" "${stdenv.cc.targetPrefix}ar"
> -        sed -i 's@LIBNCURSES_PATH ?= .*@LIBNCURSES_PATH ?= ${ncurses_static}/lib/libncurses.a@'  Make.llvm.static
> +
> +        # Darwin cannot use 'libtool -static'
> +        if [[ -n "${toString stdenv.hostPlatform.isDarwin}" ]] then

```suggestion
        if [[ -n "${toString stdenv.hostPlatform.isDarwin}" ]]; then
```
