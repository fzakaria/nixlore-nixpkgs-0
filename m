From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pipenv-poetry-migrate: fix test
Date: Thu, 06 Nov 2025 06:59:44 +0000
Message-ID: <458903.rc2497708781@nixpkgs.nixlore.dev>
In-Reply-To: <458903.rc2496506913@nixpkgs.nixlore.dev>
References: <458903@nixpkgs.nixlore.dev> <458903.rc2496506913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458903#discussion_r2497708781
X-GitHub-Login: gador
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

> Otherwise when they finally fix it, the package will fail to build due to --replace-fail

As it should, so we can fix it on update and remove the code. But I'm also just fine with disabling the test and re-enabling it after upstream updates 👍
