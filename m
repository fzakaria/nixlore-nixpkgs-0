From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.ghostel: set optimize build flags
Date: Mon, 25 May 2026 12:30:11 +0000
Message-ID: <519062.rc3298143277@nixpkgs.nixlore.dev>
In-Reply-To: <519062.rc3295955760@nixpkgs.nixlore.dev>
References: <519062@nixpkgs.nixlore.dev> <519062.rc3295955760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519062#discussion_r3298143277
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ghostel/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ghostel/package.nix
> @@ -35,6 +35,17 @@ let
> [...]
> +
> +    zigCheckFlags = [
> +      "-Dcpu=baseline"
> +    ];
> +
> +    zigBuildFlags = finalAttrs.zigCheckFlags ++ [
> +      # See https://github.com/ghostty-org/ghostty/blob/main/PACKAGING.md
> +      "-Doptimize=ReleaseFast"

ghostty suggests `-Doptimize` and there are [some issues](https://ziggit.dev/t/tricks-to-improve-optimization-level/10673/6) with `--release`, for example, `--release` can be ignored.
