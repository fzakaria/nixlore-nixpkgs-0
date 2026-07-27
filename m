From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages: strip dynamic libraries
Date: Mon, 27 Jul 2026 08:22:36 +0000
Message-ID: <542871.rc3655493076@nixpkgs.nixlore.dev>
In-Reply-To: <542871@nixpkgs.nixlore.dev>
References: <542871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542871#discussion_r3655493076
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

This is quite fragile, and will also break functionality of R (e.g., install.package). An alternative way is to leave this as is and introduce another `rMinimal` (or some other name) for users who want a smaller closure that removes libtool, Makeconf, and nukes refs in R.
