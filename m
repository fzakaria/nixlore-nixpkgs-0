From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.amazonka: fix build
Date: Thu, 28 May 2026 14:38:37 +0000
Message-ID: <525212.rc3318566539@nixpkgs.nixlore.dev>
In-Reply-To: <525212.patch.eb378a86bf47@nixpkgs.nixlore.dev>
References: <525212@nixpkgs.nixlore.dev> <525212.patch.eb378a86bf47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525212#discussion_r3318566539
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -3311,9 +3311,15 @@ with haskellLib;
>          self.microlens-pro
>        ])
>      ];
> -    amazonka = warnAfterVersion "2.0" (
> -      setAmazonkaSourceRoot "lib/amazonka" (doJailbreak super.amazonka)
> -    );
> +    amazonka = lib.pipe super.amazonka [
> +      doJailbreak

Can you open an upstream issue about the offending bounds?
