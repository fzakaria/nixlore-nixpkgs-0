From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] botan3: 3.11.1 -> 3.12.0; haskellPackages.botan-low: 0.1.0.0 -> 0.2.0.1; haskellPackages.botan-bindings: 0.2.0.0 -> 0.3.0.0
Date: Fri, 08 May 2026 18:52:04 +0000
Message-ID: <518140.rc3210711308@nixpkgs.nixlore.dev>
In-Reply-To: <518140@nixpkgs.nixlore.dev>
References: <518140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518140#discussion_r3210711308
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
> @@ -2248,7 +2248,19 @@ builtins.intersectAttrs super {
> [...]
> +
> +  # Remove version bump again, when hackage bump is recent enough
> +  botan-bindings =
> +    (overrideCabal {
> +      version = "0.3.0.0";
> +      sha256 = "sha256-tsarIc3LcUKPgSWZ+xcGPWGO2f9OF6SWHB6nmX/vJYw=";
> +    } super.botan-bindings).override
> +      { botan = pkgs.botan3; };

These changes need to be in `configuration-common.nix`, not `configuration-nix.nix`.

In that file you can then also make use of `warnAfterVersion`, which reminds us of the "remove again" part.
