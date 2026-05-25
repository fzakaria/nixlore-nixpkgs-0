From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.ghostel: set optimize build flags
Date: Mon, 25 May 2026 17:18:41 +0000
Message-ID: <519062.rc3299294047@nixpkgs.nixlore.dev>
In-Reply-To: <519062.rc3295976003@nixpkgs.nixlore.dev>
References: <519062@nixpkgs.nixlore.dev> <519062.rc3295976003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519062#discussion_r3299294047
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

> ghostty's package, which check can be run in debug only

If I read [that comment][1] right, ghostty's check can be run in modes that have "safety checks" enabled, which means both `ReleaseSafe` and `Debug`.

[1]: https://github.com/NixOS/nixpkgs/blob/4d21bfedc4f1e62de302f7f818e44589be64934f/pkgs/by-name/gh/ghostty/package.nix#L107-L108
