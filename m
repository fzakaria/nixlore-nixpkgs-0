From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.haskell-debugger: use latest hackage release
Date: Wed, 14 Oct 2026 19:34:28 +0000
Message-ID: <573027.rc4275363219@nixpkgs.nixlore.dev>
In-Reply-To: <573027.patch.e28e9abd860f@nixpkgs.nixlore.dev>
References: <573027@nixpkgs.nixlore.dev> <573027.patch.e28e9abd860f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573027#discussion_r4275363219
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -224,6 +224,18 @@ with haskellLib;
> [...]
> +    (overrideSrc {
> +      src = pkgs.fetchFromGitHub {
> +        owner = "well-typed";
> +        repo = "haskell-debugger";
> +        rev = "v0.14.0.0";
> +        hash = "sha256-2rnFKNogbFJzos3oKfMCI2IFEP3adCb5XFj2nw/BECc";
> +      };
> +    })

The `warnAfterVersion` should contain the version number that is *currently* used, without the override.

Also, you should provide `version = ...` to `overrideSrc`, I think. Otherwise the package will not carry that version, for example in the storepath?
