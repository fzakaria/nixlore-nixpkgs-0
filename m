From: "thillux" <thillux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] botan3: 3.11.1 -> 3.12.0; haskellPackages.botan-low: 0.1.0.0 -> 0.2.0.1; haskellPackages.botan-bindings: 0.2.0.0 -> 0.3.0.0
Date: Sun, 10 May 2026 17:43:37 +0000
Message-ID: <518140.rc3215257796@nixpkgs.nixlore.dev>
In-Reply-To: <518140.rc3210711308@nixpkgs.nixlore.dev>
References: <518140@nixpkgs.nixlore.dev> <518140.rc3210711308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518140#discussion_r3215257796
X-GitHub-Login: thillux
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

Should be fixed now. Thanks for the help!
