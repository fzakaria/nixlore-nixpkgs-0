From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pycolmap: init at unstable-3.12.5-openimageio
Date: Sun, 12 Oct 2025 03:14:05 +0000
Message-ID: <450758.rc2423307168@nixpkgs.nixlore.dev>
In-Reply-To: <450758.patch.39f96ce76f2a@nixpkgs.nixlore.dev>
References: <450758@nixpkgs.nixlore.dev> <450758.patch.39f96ce76f2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450758#discussion_r2423307168
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pycolmap/default.nix b/pkgs/development/python-modules/pycolmap/default.nix
> @@ -0,0 +1,53 @@
> +{ lib, buildPythonPackage, setuptools, cmake, colmap, boost, numpy
> +, scikit-build-core, ruff, ninja, pybind11, pybind11-stubgen, clang-tools, perl,
> +}:
> +let
> +  # TODO: remove when https://github.com/sizmailov/pybind11-stubgen/pull/263 is merged
> +  # Generated with; git diff ac46c10e229f1fc570600a14a644238b86ae4f99 d85d060d3ea71845186d1015e8d9ec68b292ffb5
> +  pybind11-stubgen-pybind-3 = pybind11-stubgen.overrideAttrs (old: {

IIRC, introducing a new `overrideAttr` in nixpkgs isn’t recommended since it’s brittle, but I can’t find the post 🤔
