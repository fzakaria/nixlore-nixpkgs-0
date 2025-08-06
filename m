From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/eval/compare: don't treat renames as rebuilds
Date: Wed, 06 Aug 2025 16:11:08 +0000
Message-ID: <431448.rc2257663841@nixpkgs.nixlore.dev>
In-Reply-To: <431448.rc2257651023@nixpkgs.nixlore.dev>
References: <431448@nixpkgs.nixlore.dev> <431448.rc2257651023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431448#discussion_r2257663841
X-GitHub-Login: wolfgangwalther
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

No recursion needed. Will go with `concatLists`.
