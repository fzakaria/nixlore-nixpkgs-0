From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] actions/checkout: parallelize checkout of multiple commits on tmpfs
Date: Thu, 21 Aug 2025 09:51:37 +0000
Message-ID: <435526.rc2290525913@nixpkgs.nixlore.dev>
In-Reply-To: <435526.patch.4b4aa628da83@nixpkgs.nixlore.dev>
References: <435526@nixpkgs.nixlore.dev> <435526.patch.4b4aa628da83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435526#discussion_r2290525913
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/actions/checkout/action.yml b/.github/actions/checkout/action.yml
> @@ -13,39 +13,89 @@ inputs:
>  runs:
>    using: composite
>    steps:
> -    - if: inputs.merged-as-untrusted-at
> -      # Would be great to do the checkouts in git worktrees of the existing spare checkout instead,
> -      # but Nix is broken with them:
> -      # https://github.com/NixOS/nix/issues/6073

@Mic92 for some reason the worktree checkouts seem to work with `nix flake check` and `nixpkgs-vet` now. Probably related to updating to Nix 2.30, although I thought the related bugs were not fixed, yet.
