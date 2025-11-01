From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages: revert throw
Date: Sat, 01 Nov 2025 18:59:32 +0000
Message-ID: <457521.rc2483852110@nixpkgs.nixlore.dev>
In-Reply-To: <457521.rc2483825800@nixpkgs.nixlore.dev>
References: <457521@nixpkgs.nixlore.dev> <457521.rc2483825800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457521#discussion_r2483852110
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

And yet, running the modified command (no `-A`, plain `magit` search argument) yields no derivations, either *with* or *without* the aforementioned line:
```
❯ nix-env -f "<nixpkgs>" --include nixpkgs=. --arg config "import <nixpkgs/pkgs/top-level/packages-config.nix>" -qa magit
error: selector 'magit' matches no derivations
```
