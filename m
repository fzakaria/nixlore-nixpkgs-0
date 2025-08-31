From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hydra-check: add basic passthru.tests & drop redundant patch
Date: Sun, 31 Aug 2025 06:10:39 +0000
Message-ID: <435888.rc2312275828@nixpkgs.nixlore.dev>
In-Reply-To: <435888.rc2312057669@nixpkgs.nixlore.dev>
References: <435888@nixpkgs.nixlore.dev> <435888.rc2312057669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435888#discussion_r2312275828
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hydra-check/package.nix b/pkgs/by-name/hy/hydra-check/package.nix
> @@ -53,6 +47,27 @@ rustPlatform.buildRustPackage rec {
> [...]
> +        name = "hydra-check-test";
> +        script = ''
> +          set -e
> +          if curl hydra.nixos.org > /dev/null; then
> +            hydra-check
> +          else
> +            echo "no internet access, aborting test"
> +          fi

> How do we differentiate a failure from not internet?

A test failure would only happen if `hydra-check` on line 57 returns a non-zero exit code (and thus the derivation could not be built). This runs if and only if `curl hydra.nixos.org` succeeds, i.e. when we are able to confirm that internet access is available.

> Also it is not that great to let the test fail on external factors.

The test is fairly conservative, it only fails if: there is confirmed internet access AND `hydra-check` fails. The test actually passes when there is no internet.
