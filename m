From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.willow: 1.11.0 -> 1.12.0, update dependencies
Date: Wed, 03 Dec 2025 03:21:32 +0000
Message-ID: <457359.rc2583491062@nixpkgs.nixlore.dev>
In-Reply-To: <457359.patch.d48b9acf0bb1@nixpkgs.nixlore.dev>
References: <457359@nixpkgs.nixlore.dev> <457359.patch.d48b9acf0bb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457359#discussion_r2583491062
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/willow/default.nix b/pkgs/development/python-modules/willow/default.nix
> @@ -36,17 +33,16 @@ buildPythonPackage rec {
> [...]
> -    numpy
>      opencv4
>      pytestCheckHook
> -    pillow
> -    wand
>    ]
> -  ++ optional-dependencies.heif;
> +  ++ lib.flatten (lib.attrValues optional-dependencies);

```suggestion
  ++ lib.concatAttrValues optional-dependencies;
```
