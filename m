From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/eval: fix local full eval
Date: Thu, 11 Sep 2025 15:35:41 +0000
Message-ID: <442035.rc2341479397@nixpkgs.nixlore.dev>
In-Reply-To: <442035.rc2340939704@nixpkgs.nixlore.dev>
References: <442035@nixpkgs.nixlore.dev> <442035.rc2340939704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442035#discussion_r2341479397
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

> No, the else branch is for [`singleSystem`]

Ah, ok. That makes sense.

Looks like `singleSystem` is a derivation: https://github.com/NixOS/nixpkgs/blob/a1b4ee54d5cf4bf97eb67e850ebbdba4156d7a7c/ci/eval/default.nix#L134-L134

So circling back to my earlier question:

> What happens in the `else` branch? We keep the original path-value and then later convert it into a store path using string interpolation?
>
> If so, I suspect it'd be clearer to do that explicitly now:
> 
> ```suggestion
>   combined = if lib.isPath combinedDir then builtins.storePath combinedDir else "${combinedDir}";
> ```

Since we want to convert this derivation into its `outPath`, doing it explicitly _here_ in the first instance feels the most explicit/readable way to do it?

We could be even more explicit and say:

```nix
if lib.isPath combinedDir then
  builtins.storePath combinedDir
else if lib.isDerivation combinedDir then
  "${combinedDir}"
else
  throw "unexpected type for combinedDir: ${lib.typeOf combinedDir}"
```
