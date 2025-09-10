From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/eval: fix local comparison with baseline
Date: Wed, 10 Sep 2025 15:15:35 +0000
Message-ID: <441746.rc2337102960@nixpkgs.nixlore.dev>
In-Reply-To: <441746.rc2336911228@nixpkgs.nixlore.dev>
References: <441746@nixpkgs.nixlore.dev> <441746.rc2336911228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441746#discussion_r2337102960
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

> So `combinedDir/before` and `combinedDir/after` are symlinks to store-objects?

Not these exactly, but further down, I think.



> How does this work though, when you register a dependency on a symlink path value? Does it resolve the symlink to what is (presumably) an in-store path?

Yes, `builtins.storePath` resolves symlinks. With a `nix-build ci -A eval.baseline --out-link baseline` consider this:

```
nix-repl> builtins.storePath ./baseline
"/nix/store/wjnrjs9wv8hysfqla94yhq80y2l9yy9l-nixpkgs-eval-baseline"
```

> Or in this case, where we're registering a dependency on an out-of-store directory that contains symlinks to in-store paths? (IIUC)

With the above and the following, I assume nix just follows symlinks and registers a dependency on the store-directory, not something out-of-store:

```
nix-repl> builtins.storePath ./.
error:
       … while calling the 'storePath' builtin
         at «string»:1:1:
            1| builtins.storePath ./.
             | ^

       error: path '[...]/nixpkgs' is not in the Nix store
```
