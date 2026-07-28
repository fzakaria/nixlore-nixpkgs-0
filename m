From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages: strip dynamic libraries
Date: Tue, 28 Jul 2026 12:14:54 +0000
Message-ID: <542871.rc3665391624@nixpkgs.nixlore.dev>
In-Reply-To: <542871.rc3655493076@nixpkgs.nixlore.dev>
References: <542871@nixpkgs.nixlore.dev> <542871.rc3655493076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542871#discussion_r3665391624
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/r/R/package.nix b/pkgs/by-name/r/R/package.nix
> @@ -186,8 +189,79 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    compilers='cc|gcc|g\+\+|c\+\+|cpp|clang|clang\+\+|gccgo|gfortran|g77|ld|ld\.gold|ld\.bfd|ld\.lld|ar|ranlib|nm|as|strip|dsymutil|install_name_tool|libtool|lipo|otool'
> +    for f in \
> +      $out/lib/R/etc/Makeconf $out/lib/R/etc/Renviron \
> +      $out/lib/R/bin/R $out/bin/R \
> +      $out/lib/R/bin/libtool $out/lib/R/bin/javareconf \
> +    ; do
> +      [ -f "$f" ] && sed -i -E "s#/nix/store/[a-z0-9]{32}-[^/ \"')]*/bin/($compilers)#\1#g" "$f"
> +    done

I guess it depends what you consider functional. The R-project has put effort to track the compilers used to build R, so at the very least it's changed functionality from upstream's intentions. My bigger concern is the fragility of this approach.
