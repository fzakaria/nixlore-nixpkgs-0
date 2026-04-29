From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc/python: document fixed-point arguments (#271387)
Date: Wed, 29 Apr 2026 10:50:20 +0000
Message-ID: <477149.rc3160379448@nixpkgs.nixlore.dev>
In-Reply-To: <477149.rc3156244837@nixpkgs.nixlore.dev>
References: <477149@nixpkgs.nixlore.dev> <477149.rc3156244837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477149#discussion_r3160379448
X-GitHub-Login: ShamrockLee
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

> I think finalAttrs is the most idiomatic these days, but I appreciate wanting to avoid confusion with overrideAttrs's finalAttrs.

Actually, the `finalAttrs` of `buildPythonPackage`, `overridePythonAttrs`, `stdenv.mkDerivation`, and `overrideAttrs` are exactly identical. They are all provided by `make-derivation.nix`.
