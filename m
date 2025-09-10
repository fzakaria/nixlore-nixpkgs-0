From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/eval: fix local comparison with baseline
Date: Wed, 10 Sep 2025 15:06:27 +0000
Message-ID: <441746.rc2337078432@nixpkgs.nixlore.dev>
In-Reply-To: <441746.rc2336911228@nixpkgs.nixlore.dev>
References: <441746@nixpkgs.nixlore.dev> <441746.rc2336911228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441746#discussion_r2337078432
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

> String interpolation would, as part of copying to the store, not follow these symlinks. That's why we end up with symlinks pointing nowhere in the end.

Ah, I see. So that's why we were using realpath before.

So `combinedDir/before` and `combinedDir/after` are symlinks to store-objects?

> The thing about `builtins.storePath` is not "avoid copying to the store", but "registering as dependency", IIUC.
> -- https://github.com/NixOS/nixpkgs/pull/441746#discussion_r2336960436

This makes sense.

How does this work though, when you register a dependency on a symlink path value? Does it resolve the symlink to what is (presumably) an in-store path?

Or in this case, where we're registering a dependency on an out-of-store directory that contains symlinks to in-store paths? (IIUC)
