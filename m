From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/eval/compare: don't treat renames as rebuilds
Date: Wed, 06 Aug 2025 16:04:47 +0000
Message-ID: <431448.rc2257651023@nixpkgs.nixlore.dev>
In-Reply-To: <431448.patch.c5c7cd5bc729@nixpkgs.nixlore.dev>
References: <431448@nixpkgs.nixlore.dev> <431448.patch.c5c7cd5bc729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431448#discussion_r2257651023
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/diff.nix b/ci/eval/diff.nix
> @@ -18,13 +18,22 @@ let
> [...]
>    */
>    diff =
> +    old: new:
>      let
>        filterKeys = cond: attrs: lib.attrNames (lib.filterAttrs cond attrs);
> +      oldOutputs = lib.pipe old [
> +        (lib.mapAttrsToList (_: lib.attrValues))
> +        lib.flatten

Nit: I prefer to use `concatLists` (and/or `concatMap` as appropriate) when we only need to concatenate one level of lists.

`flatten` is (ofcourse) recursive, which can lead to unexpected behaviour if the input changes at some point.

Unless we actually need/want recursive concatenation for some reason?
