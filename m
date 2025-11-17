From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkDerivation: make allowedReference/allowedRequisites nullable when __structuredAttrs is true
Date: Mon, 17 Nov 2025 09:43:44 +0000
Message-ID: <462141.rc2533395219@nixpkgs.nixlore.dev>
In-Reply-To: <462141.patch.eddb12ac9dff@nixpkgs.nixlore.dev>
References: <462141@nixpkgs.nixlore.dev> <462141.patch.eddb12ac9dff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462141#discussion_r2533395219
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -723,7 +730,7 @@ let
>                      value =
>                        let
>                          raw = zipAttrsWith (_: builtins.concatLists) [
> -                          (makeOutputChecks attrs)
> +                          attrsOutputChecksFiltered
>                            (makeOutputChecks attrs.outputChecks.${name} or { })
>                          ];

I'm trying to imagine *when* setting `allowedRe... = null` is useful - and I think it only makes sense when overriding attrs, right?

But consider this:

```nix
mkDerivation {
  __structuredAttrs = true;
  outputChecks.allowedRequisites = [ foo ];
}
```

When overriding this with `allowedRequisites = null;`, it will not have the intended effect - `foo` will still be in there.

When overriding attrs of a structuredAttrs-enabled derivation, then you just need to override `outputChecks....` and not the non-structured-attrs variant.

We only have this compatibility hack to be able to create derivations that don't specify `__structuredAttrs` at all, i.e. rely on the default, and will then still work when flipping the default later.

I think we don't need to support overrideAttrs for this thing - it's discouraged from using inside Nixpkgs anyway.
