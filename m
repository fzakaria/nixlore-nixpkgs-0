From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.ghostel: set optimize build flags
Date: Mon, 25 May 2026 17:55:07 +0000
Message-ID: <519062.rc3299402302@nixpkgs.nixlore.dev>
In-Reply-To: <519062.patch.2f155400830d@nixpkgs.nixlore.dev>
References: <519062@nixpkgs.nixlore.dev> <519062.patch.2f155400830d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519062#discussion_r3299402302
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ghostel/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ghostel/package.nix
> @@ -35,6 +35,18 @@ let
>  
>      env.EMACS_INCLUDE_DIR = "${emacs}/include";
>  
> +    dontSetZigDefaultFlags = true;
> +
> +    doCheck = true;

Note that currently only zig tests of the module are run.  Elisp tests are not.

Enabling elisp tests can be done in a future PR though.
