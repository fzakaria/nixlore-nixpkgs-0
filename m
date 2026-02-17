From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python313Packages.argostranslate: modernize, update, and enable tests
Date: Tue, 17 Feb 2026 19:42:03 +0000
Message-ID: <491472.rc2818755796@nixpkgs.nixlore.dev>
In-Reply-To: <491472.patch.de5dec98665a@nixpkgs.nixlore.dev>
References: <491472@nixpkgs.nixlore.dev> <491472.patch.de5dec98665a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491472#discussion_r2818755796
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/argostranslate/default.nix b/pkgs/development/python-modules/argostranslate/default.nix
> @@ -43,7 +48,10 @@ buildPythonPackage rec {
> [...]
>  
> -  doCheck = false; # needs network access
> +  disabledTestPaths = [
> +    # Needs files that aren't shipped with the PyPI package.
> +    "tests/test_package.py::TestPackage"
> +  ];
>  
>    nativeCheckInputs = [ pytestCheckHook ];

```suggestion
  nativeCheckInputs = [ 
    pytestCheckHook
    writableTmpDirAsHomeHook
  ];
```
