From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/eval: fix local full eval
Date: Thu, 11 Sep 2025 13:44:34 +0000
Message-ID: <442035.rc2340939704@nixpkgs.nixlore.dev>
In-Reply-To: <442035.patch.b9d4098221f2@nixpkgs.nixlore.dev>
References: <442035@nixpkgs.nixlore.dev> <442035.patch.b9d4098221f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442035#discussion_r2340939704
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/compare/default.nix b/ci/eval/compare/default.nix
> @@ -13,7 +13,7 @@
>    byName ? false,
>  }:
>  let
> -  combined = builtins.storePath combinedDir;
> +  combined = if lib.isPath combinedDir then builtins.storePath combinedDir else combinedDir;

The [documentation for `isPath`](https://nix.dev/manual/nix/2.30/language/builtins#builtins-isPath) just states:

> Return `true` if _e_ evaluates to a path, and `false` otherwise.

I guess we're relying on some implementation detail of the "evaluates" part?

Or are we just saying "if it's a store path, depend on it, otherwise create a store object from it later"? ...If so, I'm not convinced `isPath` covers all edge-cases, since it is also `true` for out-of-store path values.

---

What happens in the `else` branch? We keep the original path-value and then later convert it into a store path using string interpolation?

If so, I suspect it'd be clearer to do that explicitly now:

```suggestion
  combined = if lib.isPath combinedDir then builtins.storePath combinedDir else "${combinedDir}";
```

---

I also wonder if relying on implementation details, or niche behaviour, justifies an explanatory comment? At least now that the intended behaviour and motivation behind the specific implementation is becoming less obvious.

Based on how many questions I'm asking, I'm clearly not fully understanding why this code is the way it is, yet. So perhaps a comment would help 😁 

(I've commented on this line, but it also applies to the diff in `eval/diff.nix`.)
