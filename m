From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc/python: document fixed-point arguments (#271387)
Date: Tue, 28 Apr 2026 19:04:06 +0000
Message-ID: <477149.rc3156538156@nixpkgs.nixlore.dev>
In-Reply-To: <477149.rc3156244837@nixpkgs.nixlore.dev>
References: <477149@nixpkgs.nixlore.dev> <477149.rc3156244837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477149#discussion_r3156538156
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

It's also worth considering replacing `overridePythonAttrs` with `overrideAttrs` in this example, as I believe it is best practice to use `overrideAttrs` when overriding, so long as you are aware of the checkPhase->installCheckPhase quirks.

Maybe that should be postponed for a separate _"doc: avoid recommending `overridePythonAttrs`"_ PR, though.
