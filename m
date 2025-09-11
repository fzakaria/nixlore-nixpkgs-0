From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.blacken-docs: 1.19.1 -> 1.20.0
Date: Thu, 11 Sep 2025 05:56:07 +0000
Message-ID: <441634.c3278130314@nixpkgs.nixlore.dev>
In-Reply-To: <441634@nixpkgs.nixlore.dev>
References: <441634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441634#issuecomment-3278130314
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if blacken-docs is breaking nbqa, it's a blocker. because only nbqa depends on it in the repo.

```console
$ rg blacken-docs
pkgs/top-level/python-packages.nix
1966:  blacken-docs = callPackage ../development/python-modules/blacken-docs { };

pkgs/top-level/all-packages.nix
2594:  blacken-docs = with python3Packages; toPythonApplication blacken-docs;

pkgs/by-name/nb/nbqa/package.nix
35:        blacken-docs
115:      description = "Run ruff, isort, pyupgrade, mypy, pylint, flake8, black, blacken-docs, and more on Jupyter Notebooks";

pkgs/development/python-modules/blacken-docs/default.nix
11:  pname = "blacken-docs";
17:    repo = "blacken-docs";
29:    homepage = "https://github.com/adamchainz/blacken-docs";
30:    changelog = "https://github.com/adamchainz/blacken-docs/blob/${src.rev}/CHANGELOG.rst";
34:    mainProgram = "blacken-docs";
````
