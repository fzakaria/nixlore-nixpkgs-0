From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildPython*: extend overrideStdenvCompat to fixed-point arguments
Date: Thu, 15 Jan 2026 12:07:46 +0000
Message-ID: <477208.rc2694131205@nixpkgs.nixlore.dev>
In-Reply-To: <477208.patch.de48b6a845e7@nixpkgs.nixlore.dev>
References: <477208@nixpkgs.nixlore.dev> <477208.patch.de48b6a845e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477208#discussion_r2694131205
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/python-packages-base.nix b/pkgs/development/interpreters/python/python-packages-base.nix
> @@ -53,15 +53,28 @@ let
> [...]
> +        if lib.isFunction args then
> +          if result ? __stdenvPythonCompat then
> +            # Less reliable, as constructing with the wrong `stdenv` might lead to evaluation errors in the package definition.
> +            f'.override { stdenv = applyMsgStdenvArg result.__stdenvPythonCompat; } (
> +              finalAttrs: removeAttrs (args finalAttrs) [ "stdenv" ]
> +            )
> +          else
> +            result

Thanks to your re-ordering of the `if` branches, we can now simplify to:
```suggestion
        if lib.isFunction args && result ? __stdenvPythonCompat then
          # Less reliable, as constructing with the wrong `stdenv` might lead to evaluation errors in the package definition.
          f'.override { stdenv = applyMsgStdenvArg result.__stdenvPythonCompat; } (
            finalAttrs: removeAttrs (args finalAttrs) [ "stdenv" ]
          )
```
