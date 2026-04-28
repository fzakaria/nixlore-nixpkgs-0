From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc/python: document fixed-point arguments (#271387)
Date: Tue, 28 Apr 2026 18:05:27 +0000
Message-ID: <477149.rc3156244837@nixpkgs.nixlore.dev>
In-Reply-To: <477149.patch.f8f04a972e3c@nixpkgs.nixlore.dev>
References: <477149@nixpkgs.nixlore.dev> <477149.patch.f8f04a972e3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477149#discussion_r3156244837
X-GitHub-Login: MattSturgeon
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

I appreciate cleaning up this other example isn't the core focus of the PR, but "new" is slightly ambiguous; it kinda implies that this is a local fixpoint of just applying this extension function. However, it is actually the "final" fixpoint of all extension functions, including any that are applied later (e.g., by end-users). That is why "final" is the canonical name.

I'd be fine with either:

```suggestion
        final: prev: {
```
```suggestion
        finalArgs: prevArgs: {
```
```suggestion
        finalAttrs: prevAttrs: {
```

I think `finalAttrs` is the most idiomatic these days, but I appreciate wanting to avoid confusion with `overrideAttrs`'s `finalAttrs`.
