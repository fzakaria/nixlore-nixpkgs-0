From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/eval: fix local comparison with baseline
Date: Wed, 10 Sep 2025 14:26:46 +0000
Message-ID: <441746.rc2336960436@nixpkgs.nixlore.dev>
In-Reply-To: <441746.rc2336923508@nixpkgs.nixlore.dev>
References: <441746@nixpkgs.nixlore.dev> <441746.rc2336923508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441746#discussion_r2336960436
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/compare/default.nix b/ci/eval/compare/default.nix
> @@ -75,7 +77,7 @@ let
>    # Attrs
>    # - keys: "added", "changed", "removed" and "rebuilds"
>    # - values: lists of `packagePlatformPath`s
> -  diffAttrs = builtins.fromJSON (builtins.readFile "${combinedDir}/combined-diff.json");
> +  diffAttrs = builtins.fromJSON (builtins.readFile "${combined}/combined-diff.json");

This place was never problematic. It's the other places, for example:

```
      BEFORE_DIR = "${combined}/before";
      AFTER_DIR = "${combined}/after";
```

Here we reference whole folders. In these folders, there are symlinks to a different nix store path. This other store path is not made available to the sandbox, because it was not registered as a dependency.

The thing about `builtins.storePath` is not "avoid copying to the store", but "registering as dependency", IIUC.
