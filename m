From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cachix: dontCheck on darwin for now
Date: Wed, 10 Dec 2025 13:59:06 +0000
Message-ID: <461839.rc2606772530@nixpkgs.nixlore.dev>
In-Reply-To: <461839.rc2529703822@nixpkgs.nixlore.dev>
References: <461839@nixpkgs.nixlore.dev> <461839.rc2529703822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461839#discussion_r2606772530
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

Doesn't seem like a quick revert is in sight, so fixed that in https://github.com/NixOS/nixpkgs/pull/469600.
