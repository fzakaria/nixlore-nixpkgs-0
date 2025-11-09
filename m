From: "kpbaks" <kpbaks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lexy: init at 0.5.1
Date: Sun, 09 Nov 2025 15:58:35 +0000
Message-ID: <458137.rc2508137492@nixpkgs.nixlore.dev>
In-Reply-To: <458137.patch.ad1e1b09112a@nixpkgs.nixlore.dev>
References: <458137@nixpkgs.nixlore.dev> <458137.patch.ad1e1b09112a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458137#discussion_r2508137492
X-GitHub-Login: kpbaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/lexy/package.nix b/pkgs/by-name/le/lexy/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +      mkdocs-material
> +    ];
> +  };
> +
> +  pythonImportsCheck = [
> +    "lexy"
> +  ];
> +

```suggestion
  fetchFromGitHub,
  nix-update-script,
  versionCheckHook,
}:

python3Packages.buildPythonApplication rec {
  pname = "lexy";
  version = "0.5.1";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "antoniorodr";
    repo = "lexy";
    tag = "v${version}";
    hash = "sha256-r6Jy37Ici7l0jlQiGdF0YlbViW0Tl+0UwHMAe59YoKc=";
  };

  build-system = [
    python3Packages.setuptools
  ];

  dependencies = with python3Packages; [
    beautifulsoup4
    click
    requests
    typer
    tomlkit
  ];

  optional-dependencies = with python3Packages; {
    docs = [
      mkdocs
      mkdocs-awesome-nav
      mkdocs-material
    ];
  };

  pythonImportsCheck = [
    "lexy"
  ];
  
  nativeInstallCheckInputs = [ versionCheckHook ];
  doInstallCheck = true;
  versionCheckProgramArg = "--version";
  
  passthru.updateScript = nix-update-script {};

```
