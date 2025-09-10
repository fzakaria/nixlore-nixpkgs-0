From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/eval: fix local comparison with baseline
Date: Wed, 10 Sep 2025 14:15:18 +0000
Message-ID: <441746.rc2336923508@nixpkgs.nixlore.dev>
In-Reply-To: <441746.patch.45a765a28251@nixpkgs.nixlore.dev>
References: <441746@nixpkgs.nixlore.dev> <441746.patch.45a765a28251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441746#discussion_r2336923508
X-GitHub-Login: MattSturgeon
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

As per my "why not use the out-of-store paths" question:

Here we could do `readFile "${toString combinedDir}/combined-diff.json"` or `readDir (combinedDir + "/combined-diff.json")` to avoid a copy-to-store, _if_ that's what we wanted.

Same applies elsewhere where we're concatenating paths.
