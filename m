From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cachix: dontCheck on darwin for now
Date: Sat, 15 Nov 2025 08:30:34 +0000
Message-ID: <461839.rc2529703822@nixpkgs.nixlore.dev>
In-Reply-To: <461839.patch.186d231ace9d@nixpkgs.nixlore.dev>
References: <461839@nixpkgs.nixlore.dev> <461839.patch.186d231ace9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461839#discussion_r2529703822
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -3904,21 +3904,25 @@ with haskellLib;
> [...]
> +          drv.override {
> +            nix = self.hercules-ci-cnix-store.nixPackage;
> +            hnix-store-core = self.hnix-store-core_0_8_0_0;
> +          }
> +        )
> +      ]
> +      # https://github.com/NixOS/nixpkgs/issues/461651
> +      ++ lib.optional pkgs.stdenv.isDarwin dontCheck

Probably wanna move that to `configuration-darwin.nix` instead.
