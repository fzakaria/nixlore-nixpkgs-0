From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.{changelog-d,dconf2nix}: Propagate maintainers
Date: Fri, 27 Nov 2026 14:29:30 +0000
Message-ID: <594070.rc4720578437@nixpkgs.nixlore.dev>
In-Reply-To: <594070.rc4719894000@nixpkgs.nixlore.dev>
References: <594070@nixpkgs.nixlore.dev> <594070.rc4719894000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594070#discussion_r4720578437
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/non-hackage-packages.nix b/pkgs/development/haskell-modules/non-hackage-packages.nix
> @@ -22,9 +22,13 @@ in
> [...]
> -  changelog-d = self.callPackage ../misc/haskell/changelog-d { };
> +  changelog-d = haskellLib.overrideCabal (oldAttrs: {
> +    maintainers = (oldAttrs.maintainers or [ ]) ++ [ lib.maintainers.roberth ];
> +  }) (self.callPackage ../misc/haskell/changelog-d { });
>  
> -  dconf2nix = self.callPackage ../tools/haskell/dconf2nix/dconf2nix.nix { };
> +  dconf2nix = haskellLib.overrideCabal (oldAttrs: {
> +    maintainers = (oldAttrs.maintainers or [ ]) ++ [ lib.maintainers.gvolpe ];

I can take over in Nixpkgs, though I have not had time to maintain it upstream lately: https://github.com/nix-community/dconf2nix/issues/123
