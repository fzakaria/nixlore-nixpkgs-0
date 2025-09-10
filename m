From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/eval: fix local comparison with baseline
Date: Wed, 10 Sep 2025 14:23:56 +0000
Message-ID: <441746.rc2336950724@nixpkgs.nixlore.dev>
In-Reply-To: <441746.rc2336911228@nixpkgs.nixlore.dev>
References: <441746@nixpkgs.nixlore.dev> <441746.rc2336911228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441746#discussion_r2336950724
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/compare/default.nix b/ci/eval/compare/default.nix
> @@ -13,6 +13,8 @@
>    byName ? false,
>  }:
>  let
> +  combined = builtins.storePath combinedDir;

> Sounds like it may not be: with emphasis on _"already existing"_ it sounds like this builtin will not copy to store if the store-object doesn't exist yet (unlike string-interpolation).

That's my understanding, too. String interpolation would, as part of copying to the store, not follow these symlinks. That's why we end up with symlinks pointing nowhere in the end.

> so my follow-up question is why do we want this instead of creating a store-object if one doesn't already exist?

I assume you mean "creating via evaluation" - but the problem is that these things come from different checkouts of nixpkgs, so it's hard to get these into a single evaluation.
