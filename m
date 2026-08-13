From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.jupysql: cleanup, fix
Date: Thu, 13 Aug 2026 21:14:14 +0000
Message-ID: <552213.rc3779146476@nixpkgs.nixlore.dev>
In-Reply-To: <552213.patch.a5d024076966@nixpkgs.nixlore.dev>
References: <552213@nixpkgs.nixlore.dev> <552213.patch.a5d024076966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552213#discussion_r3779146476
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jupysql/default.nix b/pkgs/development/python-modules/jupysql/default.nix
> @@ -84,9 +84,12 @@ buildPythonPackage rec {
> [...]
>      writableTmpDirAsHomeHook
>    ]
> -  ++ optional-dependencies.dev;
> +  ++ finalAttrs.passthru.optional-dependencies.dev;
>  
>    disabledTests = [
> +    # ValueError: max() iterable argument is empty
> +    "test_columns_with_missing_values"

```suggestion
    "test_columns_with_missing_values[empty-dictionaries]"
```
