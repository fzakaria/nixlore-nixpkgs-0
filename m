From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages: revert throw
Date: Sat, 01 Nov 2025 18:49:36 +0000
Message-ID: <457521.rc2483848835@nixpkgs.nixlore.dev>
In-Reply-To: <457521.rc2483825800@nixpkgs.nixlore.dev>
References: <457521@nixpkgs.nixlore.dev> <457521.rc2483825800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457521#discussion_r2483848835
X-GitHub-Login: wolfgangwalther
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

> My experiment showed the opposite result. Are you sure? The following command still has a search result after removing that line.
>
> `nix-env -f "<nixpkgs>" --include nixpkgs=. --arg config "import <nixpkgs/pkgs/top-level/packages-config.nix>" -qaA emacsPackages.magit`

The command explicitly accesses a member of `emacsPackages` - `nix-env` will never have to decide whether to recurse or not.

Try something like this:
```
nix-env [..] -qa magit
```
Aka, don't use `-A`.
