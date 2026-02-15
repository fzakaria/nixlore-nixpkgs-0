From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.colcon-cmake: init at 0.2.29
Date: Sun, 15 Feb 2026 20:20:32 +0000
Message-ID: <465626.rc2809907882@nixpkgs.nixlore.dev>
In-Reply-To: <465626.patch.cd0d669397a6@nixpkgs.nixlore.dev>
References: <465626@nixpkgs.nixlore.dev> <465626.patch.cd0d669397a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465626#discussion_r2809907882
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/colcon-cmake/default.nix b/pkgs/development/python-modules/colcon-cmake/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  colcon-library-path,
> +  colcon-test-result,
> +  fetchFromGitHub,
> +  lib,
> +  setuptools,
> +  packaging,
> +  pytestCheckHook,
> +}:

This should look like this:
```sh
{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  # build-system
  setuptools,
  # dependencies
  colcon,
  colcon-devtools,
  packaging,
  colcon-library-path,
  colcon-test-result,
  # tests
  pytestCheckHook,
  pytest-cov-stub,
  scspell,
  writableTmpDirAsHomeHook,
}:
```
