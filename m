From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] actions/checkout: parallelize checkout of multiple commits on tmpfs
Date: Thu, 21 Aug 2025 10:31:38 +0000
Message-ID: <435526.rc2290619793@nixpkgs.nixlore.dev>
In-Reply-To: <435526.rc2290525913@nixpkgs.nixlore.dev>
References: <435526@nixpkgs.nixlore.dev> <435526.rc2290525913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435526#discussion_r2290619793
X-GitHub-Login: Mic92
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

The right way to is to always pass shallow=1. Also for older nix versions. We fixed the error message on this. Reason is that in non-shallow clones nix will fail to compute the revCount, which is what we need to provide to be compatible with old versions.
