From: "mpscholten" <mpscholten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.hasql-transaction: 1.2.2 -> 1.2.3.1
Date: Mon, 28 Sep 2026 14:21:02 +0000
Message-ID: <567888.rc4123250119@nixpkgs.nixlore.dev>
In-Reply-To: <567888.rc4123239234@nixpkgs.nixlore.dev>
References: <567888@nixpkgs.nixlore.dev> <567888.rc4123239234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567888#discussion_r4123250119
X-GitHub-Login: mpscholten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -3003,6 +3003,14 @@ with haskellLib;
> [...]
>    hasql-streams-core = warnAfterVersion "0.1.0.0" (doJailbreak super.hasql-streams-core);
>  
> +  # 2026-09-28: Stackage Nightly 2026-09-13 pins hasql-transaction 1.2.2, but
> +  # hasql-mapping 0.1.1.0 requires hasql-transaction ^>= 1.2.3. hasql-mapping is
> +  # not in Stackage, so it tracks Hackage latest and outran the pin, failing at
> +  # configure time and taking ihp and ihp-ide down with it. Current Stackage
> +  # Nightly has moved to 1.2.3.1, so drop this at the next Stackage bump.
> +  # postgrest is unaffected: it pins hasql-transaction_1_2_1 in its own overlay.

Done — trimmed to two lines:

```nix
# 2026-09-28: hasql-mapping 0.1.1.0 needs hasql-transaction >= 1.2.3, newer than
# the Stackage Nightly 2026-09-13 pin. Drop at the next Stackage bump.
```

Both changes are in a follow-up commit rather than an amend; say the word if you'd rather have it squashed.
