From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages: revert throw
Date: Sat, 01 Nov 2025 19:39:17 +0000
Message-ID: <457521.rc2483887213@nixpkgs.nixlore.dev>
In-Reply-To: <457521.rc2483825800@nixpkgs.nixlore.dev>
References: <457521@nixpkgs.nixlore.dev> <457521.rc2483825800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457521#discussion_r2483887213
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10937,6 +10937,10 @@ with pkgs;
>        pkgs' = pkgs; # default pkgs used for bootstrapping the emacs package set
>      };
>  
> +  # emacsPackages is exposed on search.nixos.org.
> +  # Also see pkgs/top-level/packages-config.nix
> +  emacsPackages = dontRecurseIntoAttrs emacs.pkgs;

> @panchoh change `-a magit` to `-a emacs-magit`. `-a` matches `name`.

Ah, thanks!

I see that this also works on the web search:
https://search.nixos.org/packages?channel=25.05&query=emacs-magit
