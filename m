From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] R: use __structuredAttrs
Date: Tue, 17 Nov 2026 11:22:03 +0000
Message-ID: <587936.rc4598876770@nixpkgs.nixlore.dev>
In-Reply-To: <587936.patch.356c10e32f7f@nixpkgs.nixlore.dev>
References: <587936@nixpkgs.nixlore.dev> <587936.patch.356c10e32f7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587936#discussion_r4598876770
X-GitHub-Login: jbedo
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

This is not equivalent to previous behaviour.  Change to
```suggestion
      AR=$(type -p ar)
      CC=$(type -p cc)
      CXX=$(type -p c++)
      RANLIB=$(type -p ranlib)
```
