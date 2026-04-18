From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: allow local networking when using iserv-proxy
Date: Sat, 18 Apr 2026 16:14:38 +0000
Message-ID: <497113.rc3105460508@nixpkgs.nixlore.dev>
In-Reply-To: <497113.rc3105456342@nixpkgs.nixlore.dev>
References: <497113@nixpkgs.nixlore.dev> <497113.rc3105456342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497113#discussion_r3105460508
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -1138,5 +1156,8 @@ lib.fix (
>      // optionalAttrs (disallowedRequisites != [ ] || disallowGhcReference) {
>        disallowedRequisites = disallowedRequisites ++ (if disallowGhcReference then [ ghc ] else [ ]);
>      }
> +    // optionalAttrs (__darwinAllowLocalNetworking || args ? __darwinLocalNetworking) {
> +      __darwinAllowLocalNetworking = true;

Not only that, but also `args ? __darwinLocalNetworking` -> `args ? __darwinAllowLocalNetworking`.
