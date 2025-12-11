From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildPython*: simplify overrideStdenvCompat and add nested-override support
Date: Thu, 11 Dec 2025 20:42:32 +0000
Message-ID: <455764.rc2612006702@nixpkgs.nixlore.dev>
In-Reply-To: <455764.rc2609065162@nixpkgs.nixlore.dev>
References: <455764@nixpkgs.nixlore.dev> <455764.rc2609065162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455764#discussion_r2612006702
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/python-packages-base.nix b/pkgs/development/interpreters/python/python-packages-base.nix
> @@ -38,25 +38,30 @@ let
> [...]
> +              buildPythonPackage.override { stdenv = customStdenv; } { }
> +          '' (f'.override { inherit (args) stdenv; } (removeAttrs args [ "stdenv" ]))
> +        else
> +          f args
> +      )
> +      // {
> +        # Preserve the effect of overrideStdenvCompat when calling `buildPython*.override`.
> +        override = lib.mirrorFunctionArgs f.override (newArgs: overrideStdenvCompat (f.override newArgs));

I may be missing your point. Are you complaining that the warning gets printed multiple times?

If so, we can use the "warning as a top-level binding" pattern:

```nix
let
  # This binding will warn the first time it is evaluated
  # Subsequent usage will re-use its value without re-evaluating,
  # so the warning only prints once.
  fooBarWarning = lib.warn "foo bar" true;

  # Example function
  functionWithAWarning =
    args:
    # When `foo == "bar"`, we evaluate `fooBarWarning`.
    # We could do this using `assert`, `builtins.seq`, etc...
    assert args.foo == "bar" -> fooBarWarning;
    args.bar;
in
```
