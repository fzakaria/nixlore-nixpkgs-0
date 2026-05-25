From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.ghostel: set optimize build flags
Date: Mon, 25 May 2026 03:55:50 +0000
Message-ID: <519062.rc3295976003@nixpkgs.nixlore.dev>
In-Reply-To: <519062.patch.2f155400830d@nixpkgs.nixlore.dev>
References: <519062@nixpkgs.nixlore.dev> <519062.patch.2f155400830d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519062#discussion_r3295976003
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ghostel/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ghostel/package.nix
> @@ -35,6 +35,17 @@ let
>  
>      env.EMACS_INCLUDE_DIR = "${emacs}/include";
>  
> +    dontSetZigDefaultFlags = true;
> +
> +    zigCheckFlags = [
> +      "-Dcpu=baseline"
> +    ];

Compared to the default `dontSetZigDefaultFlags = false`, this also exclude `--release=safe` from `zigCheckFlags`.

When not specifying a release mode, I *guess* it [defaults][2] `Debug` mode.  While the Nixpkgs default is `ReleaseSafe`.

[2]: https://ziglang.org/documentation/master/#Build-Mode

Is it intentional?  Why?
