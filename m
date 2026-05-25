From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.ghostel: set optimize build flags
Date: Mon, 25 May 2026 12:32:00 +0000
Message-ID: <519062.rc3298151265@nixpkgs.nixlore.dev>
In-Reply-To: <519062.rc3295976003@nixpkgs.nixlore.dev>
References: <519062@nixpkgs.nixlore.dev> <519062.rc3295976003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519062#discussion_r3298151265
X-GitHub-Login: Vonfry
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

I took such flags from ghostty's package, which check can be run in debug only. With a test, ghostel's tests can be run with release, I set the optimize for check as well now.
