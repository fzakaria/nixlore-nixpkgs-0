From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/stdenv: add a note about `__structuredAttrs`
Date: Wed, 15 Apr 2026 20:09:54 +0000
Message-ID: <509970.rc3089082805@nixpkgs.nixlore.dev>
In-Reply-To: <509970.patch.4683c143f348@nixpkgs.nixlore.dev>
References: <509970@nixpkgs.nixlore.dev> <509970.patch.4683c143f348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509970#discussion_r3089082805
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
> @@ -511,6 +511,32 @@ If set to `true`, `stdenv` will pass specific flags to `make` and other build to
> [...]
> +Attributes intended to be _exported_ as environment variables must must be defined in the `env` attribute.
> +
> +Attributes that are _local_ to the buildscript should be defined outside of `env`, to benefit from structured shell variables.
> +
> +::: {.important}
> +`__structuredAttrs` is a complete replacement for the way attributes are handled currently, and is the preferred default.
> +
> +`passAsFile` is disabled when `__structuredAttrs` is enabled.

How about something like this, to hint at the idiomatic solution?

```suggestion
`passAsFile` is disabled when `__structuredAttrs` is enabled, because you can read from {env}`NIX_ATTRS_JSON_FILE` instead.
```
