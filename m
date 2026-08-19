From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.nixfmt: drop
Date: Wed, 19 Aug 2026 09:28:25 +0000
Message-ID: <554040.rc3811751698@nixpkgs.nixlore.dev>
In-Reply-To: <554040.r4970598484@nixpkgs.nixlore.dev>
References: <554040@nixpkgs.nixlore.dev> <554040.r4970598484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554040#discussion_r3811751698
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
> @@ -2382,4 +2382,7 @@ builtins.intersectAttrs super {
>              self.${new};
>        }
>      )
> +  // {

*Must* be gated behind `config.allowAliases` or this breaks a lot of tooling that needs to be able to evaluate `haskellPackages`.
