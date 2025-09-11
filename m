From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/eval: fix local full eval
Date: Thu, 11 Sep 2025 14:27:44 +0000
Message-ID: <442035.rc2341153659@nixpkgs.nixlore.dev>
In-Reply-To: <442035.rc2340939704@nixpkgs.nixlore.dev>
References: <442035@nixpkgs.nixlore.dev> <442035.rc2340939704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442035#discussion_r2341153659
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

> `./baseline` will be a path, but it is unlikely to be a store path unless the CWD is in the store:

It will be the result of `nix-build ... --out-link baseline` and thus a symlink *into* the nix store. `storePath` resolves these symlinks.

> It is another thing to say ./baseline may be a symlink that resolves to a store path - is that what you mean when you say it is assumed to be a store path?

Correct. It could also be a non-symlink storepath, though - passed explicitly (the previous README version had `BASELINE=$(nix-build ...)` and then passing that value).

> Then I don't understand what the else branch is for. Should it throw?

No, the else branch is for this:

```
            afterDir = singleSystem {
              inherit quickTest evalSystem chunkSize;
            };
```
