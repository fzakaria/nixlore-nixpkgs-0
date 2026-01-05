From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildPython*: extend overrideStdenvCompat to fixed-point arguments
Date: Mon, 05 Jan 2026 19:15:37 +0000
Message-ID: <477208.rc2662542410@nixpkgs.nixlore.dev>
In-Reply-To: <477208.patch.de48b6a845e7@nixpkgs.nixlore.dev>
References: <477208@nixpkgs.nixlore.dev> <477208.patch.de48b6a845e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477208#discussion_r2662542410
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/python-packages-base.nix b/pkgs/development/interpreters/python/python-packages-base.nix
> @@ -54,17 +54,18 @@ let
> [...]
>              }: Passing `stdenv` directly to `buildPythonPackage` or `buildPythonApplication` is deprecated. You should use their `.override` function instead, e.g:
>                buildPythonPackage.override { stdenv = customStdenv; } { }
>            '';
>          in
> -        if !(lib.isFunction args) && (args ? stdenv) then
> -          f'.override { stdenv = applyMsgStdenvArg args.stdenv; } (removeAttrs args [ "stdenv" ])
> +        if result ? __stdenvPythonCompat then
> +          f.override { stdenv = applyMsgStdenvArg result.__stdenvPythonCompat; } args

One disadvantage of this technique is that we may fail early (before printing our warning) if `result` itself fails to evaluate for some reason. `result` itself may also print irrelevant traces or warnings, due to it being evaluated with the incorrect stdenv.

We can't really avoid that in the fixpoint-args scenario, but in the plain-attrs-args scenario we can.

Although a bit repetitive, we can optimistically (pessimistically?) check for `args ? stdenv` and skip evaluating `result` in the simple case. When `!(args ? stdenv)` we still need to check `result ? __stdenvPythonCompat`, of course:

```suggestion
        if !(lib.isFunction args) && (args ? stdenv) then
          f'.override { stdenv = applyMsgStdenvArg args.stdenv; } (removeAttrs args [ "stdenv" ])
        else if result ? __stdenvPythonCompat then
          f.override { stdenv = applyMsgStdenvArg result.__stdenvPythonCompat; } args
```
