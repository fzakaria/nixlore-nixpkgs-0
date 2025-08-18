From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.word2number: fix build
Date: Mon, 18 Aug 2025 20:05:50 +0000
Message-ID: <434736.rc2283340383@nixpkgs.nixlore.dev>
In-Reply-To: <434736.patch.e13b04211c27@nixpkgs.nixlore.dev>
References: <434736@nixpkgs.nixlore.dev> <434736.patch.e13b04211c27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434736#discussion_r2283340383
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/word2number/default.nix b/pkgs/development/python-modules/word2number/default.nix
> @@ -23,9 +24,7 @@ buildPythonPackage rec {
>      setuptools-scm
>    ];
>  
> -  dependencies = [
> -    future
> -  ];
> +  dependencies = [ ] ++ (lib.optional (pythonOlder "3.13") future);

```suggestion
  dependencies = lib.optionals (pythonOlder "3.13") [
    future
  ];
```
nit
