From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc/python: document fixed-point arguments (#271387)
Date: Tue, 06 Jan 2026 17:16:03 +0000
Message-ID: <477149.rc2665655520@nixpkgs.nixlore.dev>
In-Reply-To: <477149.rc2665621884@nixpkgs.nixlore.dev>
References: <477149@nixpkgs.nixlore.dev> <477149.rc2665621884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477149#discussion_r2665655520
X-GitHub-Login: ShamrockLee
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

```suggestion
::: {.note}

Some `buildPythonPackage`/`buildPythonApplication` arguments are passed down to `stdenv.mkDerivation` via `passthru` instead of passing directly.
Their final states can be accessed via `finalAttrs.passthru.${name}`, and they can be overridden via [`<pkg>.overrideAttrs`](#sec-pkg-overrideAttrs) under the `passthru` attribute.

Such arguments include:

- `disabled`
- `pyproject`
- `build-system`, `dependencies` and `optional-dependencies`

:::
```
