From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc/python: document fixed-point arguments (#271387)
Date: Wed, 07 Jan 2026 12:05:19 +0000
Message-ID: <477149.rc2668176529@nixpkgs.nixlore.dev>
In-Reply-To: <477149.rc2665621884@nixpkgs.nixlore.dev>
References: <477149@nixpkgs.nixlore.dev> <477149.rc2665621884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477149#discussion_r2668176529
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -207,6 +207,45 @@ following are specific to `buildPythonPackage`:
> [...]
> +```
> +
> +See the [general documentation on fixed-point arguments](#chap-build-helpers-finalAttrs) for more details on the benefits of this pattern.
> +
> +NOTE: The following attributes, are not available in `finalAttrs`, but are available in `finalAttrs.passthru`:
> +
> +- `format`
> +- `optional-dependencies`

How about:
```md
Their final states can be accessed via `finalAttrs.passthru.${name}`, or overridden via [`<pkg>.overrideAttrs`](#sec-pkg-overrideAttrs) in the same way.
```
> The TODO comment below is the comment that should remind us to update that text once #258246 is resolved.

Personally, I'm in favour of adding `finalAttrs` support to `overridePythonAttrs`. It's actually a trivial change (I had a patch somewhere, but I can't find it to link).

I think the main argument against doing so is the desire to deprecate `overridePythonAttrs` entirely, in favor of exclusively using `overrideAttrs`:

> As for `overridePythonAttrs`, it should be deprecated after `overrideAttrs` for Python packages is ready.
> -- https://github.com/NixOS/nixpkgs/issues/258246#issuecomment-2766907547

> I personally hope to push `overrideAttrs`, but recognize that `overridePythonAttrs` are still widely used and that Python packages' `overrideAttrs`interface still has some unsettled parts (i.e., the `check`/`installCheck` attributes).
> -- https://github.com/NixOS/nixpkgs/issues/258246#issuecomment-3711282690

Personally, I don't see the two ideas as mutually exclusive; we could add fixpoint-arg support now and still deprecate the function later, if we wanted to.

On the basis that its future direction is uncertain, I'm on the fence w.r.t. including the TODO comment, but I won't block on it 🙂

> There were other voices who wanted to hold back this PR a little bit to let this new exciting feature stabilize.

I think that was just [me justifying](https://github.com/NixOS/nixpkgs/pull/477149#issuecomment-3710609616) why we initially merged fixpoint-args support without new docs. Once @ShamrockLee is happy for this to be documented, I am too.
