From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: improve implementation of `foldAttrs`
Date: Thu, 30 Jul 2026 16:31:32 +0000
Message-ID: <547436.rc3684488631@nixpkgs.nixlore.dev>
In-Reply-To: <547436.patch.331c4cf6997c@nixpkgs.nixlore.dev>
References: <547436@nixpkgs.nixlore.dev> <547436.patch.331c4cf6997c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547436#discussion_r3684488631
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -832,9 +832,7 @@ rec {
>    */
>    foldAttrs =
>      op: nul: list_of_attrs:
> -    foldr (
> -      n: a: foldr (name: o: o // { ${name} = op n.${name} (a.${name} or nul); }) a (attrNames n)
> -    ) { } list_of_attrs;
> +    mapAttrs (name: foldr op nul) (zipAttrsWith (name: values: values) list_of_attrs);

Nit - we can use `zipAttrs`, which is defined as `zipAttrsWith (name: values: values)`. Saves a thunk on each `foldAttrs` call.
