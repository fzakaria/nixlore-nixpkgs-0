From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden-desktop: use easier dart-sass patch
Date: Sun, 04 Jan 2026 15:59:58 +0000
Message-ID: <475984.rc2659760656@nixpkgs.nixlore.dev>
In-Reply-To: <475984.patch.efa4a612ef35@nixpkgs.nixlore.dev>
References: <475984@nixpkgs.nixlore.dev> <475984.patch.efa4a612ef35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475984#discussion_r2659760656
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitwarden-desktop/package.nix b/pkgs/by-name/bi/bitwarden-desktop/package.nix
> @@ -131,12 +132,7 @@ buildNpmPackage' rec {
> [...]
>      # force our dart-sass executable
> -    substituteInPlace node_modules/sass-embedded/dist/lib/src/compiler-path.js \
> -      --replace-fail "dart-sass/src/sass.snapshot" "dart-sass/src/sass.snapshot.disabled"
> -
> -    for f in $(find node_modules/ -name sass -type f -executable); do
> -      ln -sf ${lib.getExe dart-sass} $f
> -    done
> +    echo "export const compilerCommand = ['dart-sass'];" > node_modules/sass-embedded/dist/lib/src/compiler-path.js

It might be nice to assert that this file exists to ease debugging if it goes away.
