From: "Drazhar" <Drazhar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.complexipy: init at 5.1.0
Date: Wed, 17 Dec 2025 08:59:29 +0000
Message-ID: <471486.rc2626164724@nixpkgs.nixlore.dev>
In-Reply-To: <471486.rc2625965992@nixpkgs.nixlore.dev>
References: <471486@nixpkgs.nixlore.dev> <471486.rc2625965992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471486#discussion_r2626164724
X-GitHub-Login: Drazhar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/complexipy/default.nix b/pkgs/development/python-modules/complexipy/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    typer
> +  ];
> +
> +  nativeBuildInputs = with rustPlatform; [
> +    cargoSetupHook
> +    maturinBuildHook
> +  ];
> +

The `pytestCheckHook` didn't work for me. Maybe because of the layout of complexipy. I used the [CI of complexipy](https://github.com/rohaquinlop/complexipy/blob/main/.github/workflows/CI.yml#L170) as a reference and added this:

```
  doInstallCheck = true;
  installCheckPhase = ''
    runHook preInstallCheck

    export PYTHONPATH="$out/${python.sitePackages}"
    pytest ${src}/tests/main.py

    # mirror upstream CLI test
    export PATH="$out/bin:$PATH"
    complexipy complexipy --failed

    runHook postInstallCheck
  '';
```
