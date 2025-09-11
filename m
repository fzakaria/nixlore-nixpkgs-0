From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/eval: fix local full eval
Date: Thu, 11 Sep 2025 13:56:36 +0000
Message-ID: <442035.rc2341006115@nixpkgs.nixlore.dev>
In-Reply-To: <442035.rc2340939704@nixpkgs.nixlore.dev>
References: <442035@nixpkgs.nixlore.dev> <442035.rc2340939704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442035#discussion_r2341006115
X-GitHub-Login: wolfgangwalther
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

> I guess we're relying on some implementation detail of the "evaluates" part?

No, I don't think so. We just rely on... what that thing is supposed to do.

We have this:

```
nix-build ci -A eval.full --arg baseline ./baseline
```

`baseline` here is of type path.

In `eval/default.nix` we have:

```nix
          diff {
            inherit evalSystem;
            beforeDir = baseline;
            afterDir = singleSystem {
              inherit quickTest evalSystem chunkSize;
            };
          }
```

`beforeDir` will be set to that path. But `afterDir` will be set to a derivation (aka an attrset with `type = "derivation"` and various other properties, a "derivation").

Given that `afterDir` is called "...Dir".. maybe we should change the caller instead and convert this to a path here? (not sure whether that works if we keep the `storePath` for all cases then. Would have to try...

> Or are we just saying "if it's a store path, depend on it, otherwise create a store object from it later"? ...If so, I'm not convinced `isPath` covers all edge-cases, since it is also `true` for out-of-store path values.

That's fine. If it's *any* path, we are going to assume it's a store path. We don't have any use-case for non-store paths here.
