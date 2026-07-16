From: "staticdev" <staticdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.beets: plugin improvements
Date: Thu, 16 Jul 2026 08:21:56 +0000
Message-ID: <541746.rc3593764252@nixpkgs.nixlore.dev>
In-Reply-To: <541746.rc3588971491@nixpkgs.nixlore.dev>
References: <541746@nixpkgs.nixlore.dev> <541746.rc3588971491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541746#discussion_r3593764252
X-GitHub-Login: staticdev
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

I improved the output in a separate commit as well.
