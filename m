From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pypy: fix installPhase
Date: Tue, 16 Sep 2025 10:01:37 +0000
Message-ID: <442224.rc2351771231@nixpkgs.nixlore.dev>
In-Reply-To: <442224.rc2351736112@nixpkgs.nixlore.dev>
References: <442224@nixpkgs.nixlore.dev> <442224.rc2351736112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442224#discussion_r2351771231
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/pypy/default.nix b/pkgs/development/interpreters/python/pypy/default.nix
> @@ -206,10 +216,17 @@ stdenv.mkDerivation rec {
> [...]
> +    # https://github.com/pypy/pypy/blob/release-pypy3.11-v7.3.20/pypy/tool/release/package.py#L176-L189
> +    # Upstream is not shipping config.guess, just take one from autoconf
> +    + lib.optionalString isPy3k ''
> +      $out/bin/pypy3 -m sysconfig --generate-posix-vars HOST_GNU_TYPE "$(${autoconf}/share/autoconf/build-aux/config.guess)"
> +      buildir="$(cat pybuilddir.txt)"
> +      quadruplet=$(ls $buildir | sed -E 's/_sysconfigdata__(.*).py/\1/')
> +      cp "$buildir/_sysconfigdata__$quadruplet.py" $out/lib_pypy/
> +      ln -rs "$out/lib_pypy/_sysconfigdata__$quadruplet.py" $out/lib/pypy*/

Or, ~~we put lndir in preFixup after generating sysconfigdata~~ We can't find sysconfigdata module before we lndir.
