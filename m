From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/eval/compare: don't treat renames as rebuilds
Date: Wed, 06 Aug 2025 18:49:41 +0000
Message-ID: <431448.rc2258001123@nixpkgs.nixlore.dev>
In-Reply-To: <431448.patch.c5c7cd5bc729@nixpkgs.nixlore.dev>
References: <431448@nixpkgs.nixlore.dev> <431448.patch.c5c7cd5bc729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431448#discussion_r2258001123
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/diff.nix b/ci/eval/diff.nix
> @@ -18,13 +18,20 @@ let
> [...]
>    diff =
> +    old: new:
>      let
>        filterKeys = cond: attrs: lib.attrNames (lib.filterAttrs cond attrs);
> +      oldOutputs = lib.pipe old [
> +        (lib.mapAttrsToList (_: lib.attrValues))
> +        lib.concatLists
> +        (lib.flip lib.genAttrs (_: true))

My mind tells me there's an opportunity to use `builtins.intersectAttrs` here to good effect, but I'm too lazy to do the work needed to productionize it.

It also tells me that there's something in `builtins.hasAttr` that might be of use below but I'm not sure what exactly.
