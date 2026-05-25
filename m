From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.ghostel: set optimize build flags
Date: Mon, 25 May 2026 17:04:00 +0000
Message-ID: <519062.rc3299249022@nixpkgs.nixlore.dev>
In-Reply-To: <519062.rc3295955760@nixpkgs.nixlore.dev>
References: <519062@nixpkgs.nixlore.dev> <519062.rc3295955760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519062#discussion_r3299249022
X-GitHub-Login: jian-lin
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

No strong opinion here.  Feel free to choose your preferred way.

---

All links basically refer to https://github.com/ziglang/zig/issues/19732#issuecomment-2070872820.

The "issue" you mentioned is that upstream (ghostty and ghostel) authors can override the `mode` we pass via `--release=mode`.  That won't be an issue in this case because the goal of this PR is to use upstream-decided release mode.

Since `-Doptimize` will override `--release`, presumably we can implement this PR like this.  This way is a bit more clear because we do not need to touch the unrelated `-Dcpu` and `dontSetZigDefaultFlags`.

- not enable `dontSetZigDefaultFlags`
- add `-Doptimize=ReleaseFast` to `zigBuildFlags` (maybe also `zigCheckFlags`)
