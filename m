From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.qnotero: use PEP517 python packaging
Date: Wed, 05 Nov 2025 19:58:25 +0000
Message-ID: <458918.rc2495935447@nixpkgs.nixlore.dev>
In-Reply-To: <458918.patch.5a2951ba3da8@nixpkgs.nixlore.dev>
References: <458918@nixpkgs.nixlore.dev> <458918.patch.5a2951ba3da8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458918#discussion_r2495935447
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qn/qnotero/package.nix b/pkgs/by-name/qn/qnotero/package.nix
> @@ -10,26 +10,28 @@ python3Packages.buildPythonPackage rec {
> [...]
>    };
>  
> -  propagatedBuildInputs = [
> +  build-system = [ python3Packages.setuptools ];
> +
> +  dependencies = [
>      python3Packages.pyqt5
>      libsForQt5.wrapQtAppsHook

The `wrapQtAppsHook` should be in `nativeBuildInputs` rather than `dependencies`. `dependencies` is for runtime Python dependencies, while `wrapQtAppsHook` is a build-time wrapper tool. Looking at similar Python + Qt packages like `git-cola` and `anime-downloader`, `wrapQtAppsHook` should be in `nativeBuildInputs`.
```suggestion
  nativeBuildInputs = [
    libsForQt5.wrapQtAppsHook
  ];

  dependencies = [
    python3Packages.pyqt5
```
