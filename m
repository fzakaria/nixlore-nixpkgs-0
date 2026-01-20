From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildPythonPackage: overrideStdenvCompat: show position in its warning message
Date: Tue, 20 Jan 2026 21:56:50 +0000
Message-ID: <481980.rc2710215047@nixpkgs.nixlore.dev>
In-Reply-To: <481980.patch.773f5cc8c8e1@nixpkgs.nixlore.dev>
References: <481980@nixpkgs.nixlore.dev> <481980.patch.773f5cc8c8e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481980#discussion_r2710215047
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/python-packages-base.nix b/pkgs/development/interpreters/python/python-packages-base.nix
> @@ -55,24 +55,30 @@ let
> [...]
> +                ${name}: Passing `stdenv` directly to `buildPythonPackage` or `buildPythonApplication` is deprecated. You should use their `.override` function instead, e.g:
> +                  buildPythonPackage.override { stdenv = customStdenv; } { }
> +                `stdenv` argument found at ${
> +                  if pos != null then "${pos.file}:${toString pos.line}" else "unknown position"
> +                }.
> +              '';
> +            in
> +            handleStdenvArg msg (args.${attributeName});

Redundant parens:

```suggestion
            handleStdenvArg msg args.${attributeName};
```
