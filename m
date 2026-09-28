From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.hasql-transaction: 1.2.2 -> 1.2.3.1
Date: Mon, 28 Sep 2026 14:19:27 +0000
Message-ID: <567888.rc4123233258@nixpkgs.nixlore.dev>
In-Reply-To: <567888.patch.22ad9fab4b7d@nixpkgs.nixlore.dev>
References: <567888@nixpkgs.nixlore.dev> <567888.patch.22ad9fab4b7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567888#discussion_r4123233258
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -3003,6 +3003,14 @@ with haskellLib;
> [...]
>  
> +  # 2026-09-28: Stackage Nightly 2026-09-13 pins hasql-transaction 1.2.2, but
> +  # hasql-mapping 0.1.1.0 requires hasql-transaction ^>= 1.2.3. hasql-mapping is
> +  # not in Stackage, so it tracks Hackage latest and outran the pin, failing at
> +  # configure time and taking ihp and ihp-ide down with it. Current Stackage
> +  # Nightly has moved to 1.2.3.1, so drop this at the next Stackage bump.
> +  # postgrest is unaffected: it pins hasql-transaction_1_2_1 in its own overlay.
> +  hasql-transaction = super.hasql-transaction_1_2_3_1;

```suggestion
  hasql-transaction = doDistribute super.hasql-transaction_1_2_3_1;
```
