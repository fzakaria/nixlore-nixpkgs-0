From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.optics: pick patches that make test suite pass with 9.12
Date: Mon, 29 Jun 2026 17:57:19 +0000
Message-ID: <536009.rc3493711667@nixpkgs.nixlore.dev>
In-Reply-To: <536009.patch.4132fb973672@nixpkgs.nixlore.dev>
References: <536009@nixpkgs.nixlore.dev> <536009.patch.4132fb973672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536009#discussion_r3493711667
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1151,12 +1141,33 @@ with haskellLib;
> [...]
> +      name = "optics-fix-inspection-testing-bound";
> +      url = "https://github.com/well-typed/optics/commit/d16b1ac5476c89cc94fb108fe1be268791affca6.patch";
> +      sha256 = "sha256-w0L/EXSWRQkCkFnvXYel0BNgQQhxn6zATkD3GZS5gz8=";
> +      relative = "optics";
> +    })
> +    # Test suite changes from development branch which make it pass with GHC == 9.12.*
> +    (fetchpatch {
> +      name = "optics-inspection-tesing-lower-bound.patch";

```suggestion
      name = "optics-inspection-testing-lower-bound.patch";
```
