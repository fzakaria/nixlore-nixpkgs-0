From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/eval/compare: don't treat renames as rebuilds
Date: Wed, 06 Aug 2025 16:02:25 +0000
Message-ID: <431448.rc2257645400@nixpkgs.nixlore.dev>
In-Reply-To: <431448.patch.c5c7cd5bc729@nixpkgs.nixlore.dev>
References: <431448@nixpkgs.nixlore.dev> <431448.patch.c5c7cd5bc729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431448#discussion_r2257645400
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/diff.nix b/ci/eval/diff.nix
> @@ -18,13 +18,22 @@ let
> [...]
>      let
>        filterKeys = cond: attrs: lib.attrNames (lib.filterAttrs cond attrs);
> +      oldOutputs = lib.pipe old [
> +        (lib.mapAttrsToList (_: lib.attrValues))
> +        lib.flatten
> +        lib.unique
> +        (map (lib.flip lib.nameValuePair true))
> +        lib.listToAttrs

Would this be simpler with `genAttrs`?

```suggestion
        (lib.flip lib.genAttrs (_: true))
```
