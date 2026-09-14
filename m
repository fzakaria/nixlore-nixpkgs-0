From: "yunfachi" <yunfachi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] godot-mono: allow using dotnet from environment
Date: Mon, 14 Sep 2026 06:03:16 +0000
Message-ID: <563053.rc4002567970@nixpkgs.nixlore.dev>
In-Reply-To: <563053.patch.fb7ba009b9db@nixpkgs.nixlore.dev>
References: <563053@nixpkgs.nixlore.dev> <563053.patch.fb7ba009b9db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563053#discussion_r4002567970
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/godot/common.nix b/pkgs/development/tools/godot/common.nix
> @@ -87,15 +89,48 @@ assert lib.asserts.assertOneOf "withPrecision" withPrecision [
>    "single"
>    "double"
>  ];
> +let
> +  # we're including sdk 8 as without it the build breaks if it can't find a specific package from 8.0.0
> +  # the potentially overriden sdk is first to prioritize it over the default
> +  _dotnet-sdk =

`_`prefix is mainly used for unused identifiers. For alternate identifiers, the `'` suffix is used.

```suggestion
  dotnet-sdk' =
```
