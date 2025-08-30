From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hydra-check: add basic passthru.tests & drop redundant patch
Date: Sat, 30 Aug 2025 18:47:51 +0000
Message-ID: <435888.rc2312057669@nixpkgs.nixlore.dev>
In-Reply-To: <435888.patch.3a7a71082278@nixpkgs.nixlore.dev>
References: <435888@nixpkgs.nixlore.dev> <435888.patch.3a7a71082278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435888#discussion_r2312057669
X-GitHub-Login: SuperSandro2000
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

How do we differentiate a failure from no internet? Also it is not that great to let the test fail on external factors.
