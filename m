From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] buildPythonPackage: move assertions to `meta.problems` to optimise and expand coverage
Date: Tue, 20 Oct 2026 13:15:03 +0000
Message-ID: <576379.rc4325356700@nixpkgs.nixlore.dev>
In-Reply-To: <576379.patch.d11b0ac1c4c2@nixpkgs.nixlore.dev>
References: <576379@nixpkgs.nixlore.dev> <576379.patch.d11b0ac1c4c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576379#discussion_r4325356700
X-GitHub-Login: MattSturgeon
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

Re commit: `buildPythonPackage: add finalAttrs.name to stdenv arg deprecation message`

EDIT: the review comment shows on the wrong line, it relates to 'buildPythonPackage-internal-stdenv'.

---

I wonder if it'd be better to _replace_ the `` `buildPythonPackage`/`buildPythonApplication`: `` context with `finalAttrs.name`, since the error is about the package, and the next line explains you need to override `` `buildPythonPackage.override` or `buildPythonApplication.override` `` instead.

```suggestion
                ${finalAttrs.name}: Deprecated argument `stdenv` found${posString}
```

---

Also, is it possible for `finalAttrs.name` to be missing? E.g. if a package is still WIP and has not defined `pname` yet? Or an out-of-tree package that isn't following best-practices? If so, these packages would not get a sane error message unless we do:
```nix
finalAttrs.name or "`buildPythonPackage`/`buildPythonApplication`"
```
