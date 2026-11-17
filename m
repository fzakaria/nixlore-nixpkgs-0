From: "de11n" <de11n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] R: use __structuredAttrs
Date: Tue, 17 Nov 2026 14:42:12 +0000
Message-ID: <587936.rc4601144886@nixpkgs.nixlore.dev>
In-Reply-To: <587936.rc4598876770@nixpkgs.nixlore.dev>
References: <587936@nixpkgs.nixlore.dev> <587936.rc4598876770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587936#discussion_r4601144886
X-GitHub-Login: de11n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/r/R/package.nix b/pkgs/by-name/r/R/package.nix
> @@ -129,42 +129,48 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    LDFLAGS="-L${lib.getLib stdenv.cc.libcxx}/lib"
> -  ''
> -  + ''
> +    configureFlags+=(
> +      AR=$(type -p $AR)
> +      CC=$(type -p $CC)
> +      CXX=$(type -p $CXX)
> +      RANLIB=$(type -p $RANLIB)

I think the new version is more correct. The only reason we're re-assigning `AR`, etc. is because R embeds the paths into its environment. I think it's more semantically accurate to simply turn X into "absolute path to X." For example, `AR=$(type -p ar)` will forget/erase what `AR` used to be. This can affect cross-compilation (though I think this will still embed the wrong things if using cross-compilation). It can also affect `pre/post` patch hooks or stdenv adapters.
