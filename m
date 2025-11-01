From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages: revert throw
Date: Sat, 01 Nov 2025 19:32:05 +0000
Message-ID: <457521.rc2483884267@nixpkgs.nixlore.dev>
In-Reply-To: <457521.rc2483825800@nixpkgs.nixlore.dev>
References: <457521@nixpkgs.nixlore.dev> <457521.rc2483825800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457521#discussion_r2483884267
X-GitHub-Login: jian-lin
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

@panchoh change `-qa magit` to `-qa emacs-magit`.  `-q` matches `name`.
