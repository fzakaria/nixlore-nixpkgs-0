From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages: strip dynamic libraries
Date: Tue, 28 Jul 2026 13:15:52 +0000
Message-ID: <542871.rc3665793039@nixpkgs.nixlore.dev>
In-Reply-To: <542871.rc3655493076@nixpkgs.nixlore.dev>
References: <542871@nixpkgs.nixlore.dev> <542871.rc3655493076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542871#discussion_r3665793039
X-GitHub-Login: aduh95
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

> so at the very least it's changed functionality from upstream's intentions

I think that's fair, though I would argue that those intentions is kinda at odd with Nix philosophy – or at least `install.package` is (as a Nix user I'd want my R deps to be managed by Nix, not built locally).
That being said, given that `pkgs.R` is overrideable, let me remove it from this PR and keep that PR focused on `rPackages` which is not overrideable AFAICT, and shouldn't break any functionality.
