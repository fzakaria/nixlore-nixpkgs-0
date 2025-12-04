From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.bcrypt: fix cross build
Date: Thu, 04 Dec 2025 07:09:05 +0000
Message-ID: <467741.rc2587838410@nixpkgs.nixlore.dev>
In-Reply-To: <467741.patch.d78392b61cc6@nixpkgs.nixlore.dev>
References: <467741@nixpkgs.nixlore.dev> <467741.patch.d78392b61cc6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467741#discussion_r2587838410
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bcrypt/default.nix b/pkgs/development/python-modules/bcrypt/default.nix
> @@ -39,12 +39,9 @@ buildPythonPackage rec {
> [...]
> -  build-system = [
> -    setuptools
> -    setuptools-rust
> -  ];
> -
>    nativeBuildInputs = [
> +    setuptools
> +    setuptoolsRustBuildHook

```suggestion
    setuptoolsRustBuildHook # setuptools-rust is insufficient for cross
```
