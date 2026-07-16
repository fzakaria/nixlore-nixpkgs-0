From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.beets: plugin improvements
Date: Thu, 16 Jul 2026 11:49:30 +0000
Message-ID: <541746.rc3595138752@nixpkgs.nixlore.dev>
In-Reply-To: <541746.patch.5c0ea6b2d536@nixpkgs.nixlore.dev>
References: <541746@nixpkgs.nixlore.dev> <541746.patch.5c0ea6b2d536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541746#discussion_r3595138752
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/beets/default.nix b/pkgs/development/python-modules/beets/default.nix
> @@ -524,39 +525,40 @@ buildPythonPackage (finalAttrs: {
> [...]
> +                });
> +          in
> +          {
> +            "with-single-plugin-${pluginName}" = beetsWithSinglePlugin;
> +            "single-plugin-${pluginName}" = runCommand "beets-single-plugin-${pluginName}-test" { } ''
>                set -euo pipefail
>                export HOME=$(mktemp -d)
>                export PATH=${lib.makeBinPath pluginAttrs.wrapperBins}:$PATH

BTW This is wrong - the `$PATH` should be injected in the wrapper of the `beetsWithSinglePlugin` package, not in the test!
