From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: allow local networking when using iserv-proxy
Date: Wed, 11 Mar 2026 11:17:36 +0000
Message-ID: <497113.rc2917683280@nixpkgs.nixlore.dev>
In-Reply-To: <497113.patch.26f809bd670b@nixpkgs.nixlore.dev>
References: <497113@nixpkgs.nixlore.dev> <497113.patch.26f809bd670b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497113#discussion_r2917683280
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -1154,5 +1155,8 @@ lib.fix (
>      // optionalAttrs (disallowedRequisites != [ ] || disallowGhcReference) {
>        disallowedRequisites = disallowedRequisites ++ (if disallowGhcReference then [ ghc ] else [ ]);
>      }
> +    // optionalAttrs __darwinAllowLocalNetworking {
> +      __darwinAllowLocalNetworking = true; # iserv-proxy needs local network access
> +    }

I think the comment should go to where the condition is formulated actually (where the args are).

```suggestion
    // optionalAttrs (__darwinAllowLocalNetworking || args ? __darwinLocalNetworking) {
      inherit __darwinAllowLocalNetworking;
    }
```
