From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pipenv-poetry-migrate: fix test
Date: Wed, 05 Nov 2025 23:25:22 +0000
Message-ID: <458903.rc2496506913@nixpkgs.nixlore.dev>
In-Reply-To: <458903.patch.8f8fce52d44f@nixpkgs.nixlore.dev>
References: <458903@nixpkgs.nixlore.dev> <458903.patch.8f8fce52d44f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458903#discussion_r2496506913
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pipenv-poetry-migrate/package.nix b/pkgs/by-name/pi/pipenv-poetry-migrate/package.nix
> @@ -18,16 +18,18 @@ python3Packages.buildPythonApplication rec {
> [...]
> -
>    dependencies = with python3Packages; [
>      setuptools # for pkg_resources
>      tomlkit
>      typer
>    ];
>  
> +  # typer for Click >= 8.2 removed "mix_stderr", upstream pins to 8.1.8

I think we should instead skip the test - and re-enable it when upstream adopts newer `click`. Otherwise when they finally fix it, the package will fail to build due to `--replace-fail`.

```
  disabledTestPaths = [ "tests/test_cli.py" ];
```
