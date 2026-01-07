From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc/python: document fixed-point arguments (#271387)
Date: Wed, 07 Jan 2026 11:45:04 +0000
Message-ID: <477149.rc2668118198@nixpkgs.nixlore.dev>
In-Reply-To: <477149.rc2665621884@nixpkgs.nixlore.dev>
References: <477149@nixpkgs.nixlore.dev> <477149.rc2665621884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477149#discussion_r2668118198
X-GitHub-Login: doronbehar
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

> Seems reasonable overall 👍🏻
>
> If I'm nitpicking,

Don't worry about it, I'm patient and your comments are great :+1: .

> it feels odd to explicitly mention `overrideAttrs` here:
>
> > Therefore the final states of these attributes can be accessed via `finalAttrs.passthru.${name}`, and they can be overridden via [`<pkg>.overrideAttrs`](#sec-pkg-overrideAttrs) under the `passthru` attribute.
>
> ...`overrideAttrs` uses the _same_ `finalAttrs` fixpoint arg as `mkDerivation` (and by extension `buildPythonPackage`), so calling it out explicitly with an _"and"_ feels like we're implying it does things differently.
>
> That said, I get where you're coming from. It's probably helpful to highlight that this "`finalAttrs` is different to the initial `args`" quirk _also_ applies in `overrideAttrs`.

TBH I'm not sure I fully understood how you understood the docs I read :). I think when @ShamrockLee chose to explicitly mention `overrideAttrs` they did that to imply to use `.overrideAttrs` and not `.overridePythonAttrs`, since the latter doesn't support the signature `(finalAttrs: prevAttrs: {})`. I tried to do that while not shaming ourselves that this feature is not yet supported due to https://github.com/NixOS/nixpkgs/issues/258246 :). The TODO comment below is the comment that should remind us to update that text once https://github.com/NixOS/nixpkgs/issues/258246 is resolved.

Maybe we can be optimistic that https://github.com/NixOS/nixpkgs/issues/258246 will be resolved soon and we can postpone this `.note` phrasing to afterwards? There were other voices who wanted to hold back this PR a little bit to let this new exciting feature stabilize.
