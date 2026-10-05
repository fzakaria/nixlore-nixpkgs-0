From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildPythonPackage: fix <pkg>.overridePythonAttrs correctness regarding meta.problems.unsupportedPython
Date: Mon, 05 Oct 2026 22:56:59 +0000
Message-ID: <570621.rc4189723591@nixpkgs.nixlore.dev>
In-Reply-To: <570621.patch.85831189d6c6@nixpkgs.nixlore.dev>
References: <570621@nixpkgs.nixlore.dev> <570621.patch.85831189d6c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570621#discussion_r4189723591
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/python-packages-base.nix b/pkgs/development/interpreters/python/python-packages-base.nix
> @@ -101,30 +101,80 @@ let
> [...]
> +        unsupportedPython = { };
> +      };
> +    in
> +    args:
> +    let
> +      argsWithoutDisabled = removeAttrs args [ "disabled" ];
> +    in
> +    if args ? disabled -> args.disabled == args ? meta.problems.unsupportedPython then

This isn't helping - the `->` operator desugars to
```nix
if !args ? disabled || args.disabled == args ? meta.problems.unsupportedPython
```
The whole point of this condition is that we should be able to _skip_ the `removeAttrs` if `!args ? disabled`. I'd also prefer to avoid a let variable on every single call to `buildPythonPackage`, as it's not zero-cost.
