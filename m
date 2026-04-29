From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc/python: document fixed-point arguments (#271387)
Date: Wed, 29 Apr 2026 05:45:55 +0000
Message-ID: <477149.rc3158854263@nixpkgs.nixlore.dev>
In-Reply-To: <477149.rc3156244837@nixpkgs.nixlore.dev>
References: <477149@nixpkgs.nixlore.dev> <477149.rc3156244837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477149#discussion_r3158854263
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -237,29 +292,23 @@ the overrides for packages in the package set.
> [...]
> -  in
> -  python.withPackages (ps: [ ps.blaze ])
> -).env
> +let
> +  python = pkgs.python3.override {
> +    packageOverrides = self: super: {
> +      pandas = super.pandas.overridePythonAttrs (
> +        newArgs: oldArgs: {

> Maybe that should be postponed for a separate _"doc: avoid recommending `overridePythonAttrs`"_ PR, though.

I agree! This change should be part of these changes:

- https://github.com/NixOS/nixpkgs/pull/379637
- https://github.com/NixOS/nixpkgs/pull/469804

> I think `finalAttrs` is the most idiomatic these days,

I agree with this too, thanks :).

> I appreciate wanting to avoid confusion with `overrideAttrs`'s `finalAttrs`.

Actually, I think using the name `finalAttrs` makes it easier to remember that this is part of the same pattern - although there are 2 arguments for `.overrideAttrs`.
