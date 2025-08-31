From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hydra-check: add basic passthru.tests & drop redundant patch
Date: Sun, 31 Aug 2025 06:22:46 +0000
Message-ID: <435888.rc2312281985@nixpkgs.nixlore.dev>
In-Reply-To: <435888.rc2312057669@nixpkgs.nixlore.dev>
References: <435888@nixpkgs.nixlore.dev> <435888.rc2312057669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435888#discussion_r2312281985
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

Updated and force-pushed:
- added a comment to explain this more clearly
- instead of "aborting test", say "skipping test"

Diff here: https://github.com/NixOS/nixpkgs/compare/cef3f57fc00cd9b93450a3696ce068a82106c21c..3a7a71082278150574d567e2092ed3b48a6e42a1
