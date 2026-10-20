From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] buildPythonPackage: move assertions to `meta.problems` to optimise and expand coverage
Date: Tue, 20 Oct 2026 14:04:19 +0000
Message-ID: <576379.rc4325882771@nixpkgs.nixlore.dev>
In-Reply-To: <576379.rc4325356700@nixpkgs.nixlore.dev>
References: <576379@nixpkgs.nixlore.dev> <576379.rc4325356700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576379#discussion_r4325882771
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
> @@ -483,7 +483,7 @@ lib.extendMkDerivation {
>                  posString = lib.optionalString (pos != null) " at ${pos.file}:${toString pos.line}";
>                in
>                ''
> -                `buildPythonPackage`/`buildPythonApplication`: Deprecated argument `stdenv` found${posString}
> +                `buildPythonPackage`/`buildPythonApplication`: ${finalAttrs.name}: Deprecated argument `stdenv` found${posString}

> I wonder if it'd be better to _replace_ the `` `buildPythonPackage`/`buildPythonApplication` ``

Good idea.

> and the next line explains you need to override `` `buildPythonPackage.override` or `buildPythonApplication.override` `` instead.

And the problem name actually contains `buildPythonPackage`.

> whether other messages should follow the same pattern or not.

We could make them all begin with `${finalAttrs.name}` for the reasons above.

> Also, is it possible for `finalAttrs.name` to be missing? E.g. if a package is still WIP and has not defined `pname` yet?

`mk-python-derivation.nix` always sets the `name` attribute, and requires- either the `name` argument or the `pname` and `version` pair.
Lacking these arguments causes syntax error.
