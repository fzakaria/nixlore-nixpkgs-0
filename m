From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/eval: fix local full eval
Date: Thu, 11 Sep 2025 18:23:13 +0000
Message-ID: <442035.rc2341997166@nixpkgs.nixlore.dev>
In-Reply-To: <442035.patch.b9d4098221f2@nixpkgs.nixlore.dev>
References: <442035@nixpkgs.nixlore.dev> <442035.patch.b9d4098221f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442035#discussion_r2341997166
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/compare/default.nix b/ci/eval/compare/default.nix
> @@ -13,7 +13,12 @@
>    byName ? false,
>  }:
>  let
> -  combined = builtins.storePath combinedDir;
> +  # Usually we expect a derivation, but when evaluating in multiple separate steps, we pass

If what @philiptaron is saying about `toDerivation` being unreliable when you try and use its result as an _actual_ derivation is accurate, then my preference shifts back to something like:


```suggestion
  combined = "${if lib.isDerivation combinedDir then combinedDir else lib.toDerivation combinedDir}";
```

Or

```suggestion
  combined = if lib.isDerivation combinedDir then "${combinedDir}" else builtins.storePath combinedDir;
```

As these are explicit about returning a store path rather than a maybe-real/maybe-fake derivation-attrset.

I'm open to counter arguments or a demonstration that `toDerivation` doesn't cause the issues Philip alludes to, though.

(Edit: my comment ended up on the wrong line, so my suggestions are messed up)
