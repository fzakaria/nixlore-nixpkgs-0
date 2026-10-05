From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildPythonPackage: fix <pkg>.overridePythonAttrs correctness regarding meta.problems.unsupportedPython
Date: Mon, 05 Oct 2026 23:09:45 +0000
Message-ID: <570621.rc4189807955@nixpkgs.nixlore.dev>
In-Reply-To: <570621.patch.85831189d6c6@nixpkgs.nixlore.dev>
References: <570621@nixpkgs.nixlore.dev> <570621.patch.85831189d6c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570621#discussion_r4189807955
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/python-packages-base.nix b/pkgs/development/interpreters/python/python-packages-base.nix
> @@ -101,30 +101,80 @@ let
> [...]
> +      };
> +    in
> +    args:
> +    if args ? disabled then
> +      if args.disabled == args ? meta.problems.unsupportedPython then
> +        removeAttrs args [ "disabled" ]
> +      else if args.disabled then
> +        removeAttrs args [ "disabled" ]

```suggestion
    let
      boilerplateProblems = {
        unsupportedPython = { };
      };
      ignoredNames = [ "disabled" ];
    in
    args:
    if args ? disabled then
      if args.disabled == args ? meta.problems.unsupportedPython then
        removeAttrs args ignoredNames
      else if args.disabled then
        removeAttrs args ignoredNames
```
Means we only have to allocate this list once. Only a problem for when `disabled` is true, but a free win regardless.
