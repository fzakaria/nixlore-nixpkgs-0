From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.beets: plugin improvements
Date: Wed, 15 Jul 2026 16:18:55 +0000
Message-ID: <541746.rc3588971491@nixpkgs.nixlore.dev>
In-Reply-To: <541746.patch.5c0ea6b2d536@nixpkgs.nixlore.dev>
References: <541746@nixpkgs.nixlore.dev> <541746.patch.5c0ea6b2d536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541746#discussion_r3588971491
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/beets/default.nix b/pkgs/development/python-modules/beets/default.nix
> @@ -497,7 +523,62 @@ buildPythonPackage (finalAttrs: {
> [...]
> +                --help > $out/stdout 2> $out/stderr
> +
> +              # beet exits successfully when a plugin fails to load, so its
> +              # stderr must also be checked for the diagnostic.
> +              if grep -Fq "error loading plugin" $out/stderr; then
> +                cat $out/stderr >&2
> +                exit 1
> +              fi

Maybe `cat $out/stdout` _and_ `$out/stderr` anyway? Would be nice to see the outputs in the build log too. Use `echo --------` or something to separate the outputs or something.
