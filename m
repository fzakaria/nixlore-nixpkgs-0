From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.mkDerivation: prepare for structuredAttrs
Date: Sun, 03 May 2026 10:35:21 +0000
Message-ID: <502579.rc3177978223@nixpkgs.nixlore.dev>
In-Reply-To: <502579.patch.91cc0e65e28e@nixpkgs.nixlore.dev>
References: <502579@nixpkgs.nixlore.dev> <502579.patch.91cc0e65e28e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502579#discussion_r3177978223
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -524,13 +544,17 @@ let
> [...]
> +    )
> +  ]
>    ++ setupHaskellDepends
>    ++ collectedToolDepends
> -  ++ optional stdenv.hostPlatform.isGhcjs nodejs;
> +  ++ optionals (stdenv.hostPlatform.isGhcjs) [
> +    nodejs
> +  ];

I don't think the changes to `nativeBuildInputs` are required / useful for structuredAttrs.
