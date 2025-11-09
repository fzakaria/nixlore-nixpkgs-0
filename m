From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskell.packages.ghc902Binary: fix the eval
Date: Sun, 09 Nov 2025 17:39:44 +0000
Message-ID: <460053.rc2508213306@nixpkgs.nixlore.dev>
In-Reply-To: <460053.patch.eba8164d0c53@nixpkgs.nixlore.dev>
References: <460053@nixpkgs.nixlore.dev> <460053.patch.eba8164d0c53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460053#discussion_r2508213306
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.0.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.0.x.nix
> @@ -37,4 +39,15 @@ self: super: {
> [...]
>    xhtml = null;
>    Win32 = null;
> +
> +  # Becomes a core package in GHC >= 9.8
> +  semaphore-compat = doDistribute self.semaphore-compat_1_0_0;
> +
> +  # Becomes a core package in GHC >= 9.10
> +  os-string = doDistribute self.os-string_2_0_8;

Does this actually build successfully?
