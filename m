From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/eval: fix local comparison with baseline
Date: Wed, 10 Sep 2025 14:12:23 +0000
Message-ID: <441746.rc2336911228@nixpkgs.nixlore.dev>
In-Reply-To: <441746.patch.45a765a28251@nixpkgs.nixlore.dev>
References: <441746@nixpkgs.nixlore.dev> <441746.patch.45a765a28251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441746#discussion_r2336911228
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/compare/default.nix b/ci/eval/compare/default.nix
> @@ -13,6 +13,8 @@
>    byName ? false,
>  }:
>  let
> +  combined = builtins.storePath combinedDir;

Q: is `storePath` the same as using string-interpolation to create a new store-object? I.e. `combined = "${combinedDir}";`

Reading [the docs](https://nix.dev/manual/nix/2.30/language/builtins#builtins-storePath), I think I'm answering my own question...

> This function allows you to define a dependency on an already existing store path.

Sounds like it may not be: with emphasis on _"already existing"_ it sounds like this builtin will not copy to store if the store-object doesn't exist yet (unlike string-interpolation).

Also:

> Not available in [pure evaluation mode](https://nix.dev/manual/nix/2.30/command-ref/conf-file#conf-pure-eval).

...so my follow-up question is why do we want this instead of _creating_ a store-object if one doesn't already exist? Or alternatively, since we aren't using flake eval here, why not work directly with the original out-of-store paths instead of store-objects?
