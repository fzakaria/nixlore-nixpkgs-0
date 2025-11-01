From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages: revert throw
Date: Sat, 01 Nov 2025 18:13:31 +0000
Message-ID: <457521.rc2483825800@nixpkgs.nixlore.dev>
In-Reply-To: <457521.patch.e6112d24d0fc@nixpkgs.nixlore.dev>
References: <457521@nixpkgs.nixlore.dev> <457521.patch.e6112d24d0fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457521#discussion_r2483825800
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

If we choose to undeprecate `emacsPackages`, shouldn't the following line be removed?

https://github.com/NixOS/nixpkgs/blob/6be30840ef61e630df95a1cf880cc457fb4b946d/pkgs/top-level/packages-config.nix#L18-L20


IIUC, removing that line is the main motivation of #437197.  It is weird to undeprecate `emacsPackages` and keep that line at the same time.
