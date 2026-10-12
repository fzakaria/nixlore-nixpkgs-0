From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildPythonPackage: remove deprecated `stdenv` argument compatibility layer
Date: Mon, 12 Oct 2026 19:55:22 +0000
Message-ID: <570872.rc4251815398@nixpkgs.nixlore.dev>
In-Reply-To: <570872.rc4224380495@nixpkgs.nixlore.dev>
References: <570872@nixpkgs.nixlore.dev> <570872.rc4224380495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570872#discussion_r4251815398
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
> @@ -449,12 +442,31 @@ lib.extendMkDerivation {
> [...]
>                  meta.problems.unsupportedPython.message
>                    or "${removePrefix namePrefix finalAttrs.name} not supported for interpreter ${python.executable}";
>              };
> +
> +            ## Implementation details, subject to changes
> +
> +            # Deprecated argument stdenv (internal)
> +            ${if attrs ? stdenv then "buildPythonPackage-attrs-stdenv" else null} = {

I took a look at `overriding.nix` and I agree, there's nothing there currently that needs changing.

However, I still think it'd be great to add tests covering the _deprecated_ usage. Now that we use `meta.problems`, we can evaluate a problematic package without tripping up on actual eval errors, so long as we don't evaluate things like its `outPath`.

For example, we could assert that the relevant _'problem'_ is present on the result.
