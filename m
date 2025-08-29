From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcovr: fix
Date: Fri, 29 Aug 2025 11:57:45 +0000
Message-ID: <438228.rc2309976515@nixpkgs.nixlore.dev>
In-Reply-To: <438228.patch.71d4e501c8cd@nixpkgs.nixlore.dev>
References: <438228@nixpkgs.nixlore.dev> <438228.patch.71d4e501c8cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438228#discussion_r2309976515
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gc/gcovr/package.nix b/pkgs/by-name/gc/gcovr/package.nix
> @@ -22,6 +22,10 @@ python3Packages.buildPythonPackage rec {
>    preBuild = ''
>      substituteInPlace pyproject.toml \
>        --replace-fail "hatchling==1.26.1" "hatchling"
> +    substituteInPlace pyproject.toml \
> +      --replace-fail "hatch-fancy-pypi-readme==24.1.0" "hatch-fancy-pypi-readme>=24.1.0"
> +    substituteInPlace pyproject.toml \
> +      --replace-fail "hatch-vcs==0.4.0" "hatch-vcs>=0.4.0"

Note: theses are listed in `require`, so applying `pythonRelaxDeps` will not work. Patching with `substituteInPlace` is the proper fix!
