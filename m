From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildPythonPackage: overrideStdenvCompat: show position in its warning message
Date: Tue, 20 Jan 2026 21:55:31 +0000
Message-ID: <481980.rc2710211757@nixpkgs.nixlore.dev>
In-Reply-To: <481980.patch.773f5cc8c8e1@nixpkgs.nixlore.dev>
References: <481980@nixpkgs.nixlore.dev> <481980.patch.773f5cc8c8e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481980#discussion_r2710211757
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/python-packages-base.nix b/pkgs/development/interpreters/python/python-packages-base.nix
> @@ -55,24 +55,30 @@ let
> [...]
> -            name:
> -            lib.warnIf (lib.oldestSupportedReleaseIsAtLeast 2511) ''
> -              ${name}: Passing `stdenv` directly to `buildPythonPackage` or `buildPythonApplication` is deprecated. You should use their `.override` function instead, e.g:
> -                buildPythonPackage.override { stdenv = customStdenv; } { }
> -            '';
> +          handleStdenvArg = lib.warnIf (lib.oldestSupportedReleaseIsAtLeast 2511);
> +          getAssertedStdenv =
> +            args: attributeName:

How about:

```suggestion
            attrs: attrName:
```

?

1. `attrs` avoids shadowing the outer `args
2. `attrs` clarifies this could be args or a resulting derivation
3. `attrName` should be clear enough for anyone familiar with nix
