From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsPackages.elpaca: 0-unstable-2025-02-16 -> 0-unstable-2025-11-06
Date: Sun, 04 Jan 2026 05:13:46 +0000
Message-ID: <470901.rc2659369881@nixpkgs.nixlore.dev>
In-Reply-To: <470901.rc2658832610@nixpkgs.nixlore.dev>
References: <470901@nixpkgs.nixlore.dev> <470901.rc2658832610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470901#discussion_r2659369881
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/elpaca/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/elpaca/default.nix
> @@ -6,25 +6,67 @@
> [...]
>    };
>  
>    nativeBuildInputs = [ git ];
>  
> +  # Moves extensions into the source root directory to install them.
> +  # Disables warnings related to being used with package.el and not matching the installer
> +  # Points the elpaca-repos-directory to the installed package in the nix store
> +  postPatch =

The root of the issue is that elpaca expects that Package.el is disabled in early-init.el `(setq package-enable-at-startup nil)`. But disabling Package.el will not allow elpaca to be loaded, so the warnings are converted to ignores.  

> mixing Package.el and elpaca packages leads to undefined behavior with certain packages

I encountered this with magit and Project.el where magit's project.el dispatch command wouldn't load for project.el 

- https://github.com/magit/magit/discussions/4657

Adding the snippet mentioned here fixes it, more importantly **it's reproducible on emacs without elpaca using just Package.el** so it's likely not related to elpaca itself.
