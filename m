From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ceres-solver: 2.1.0 -> 2.2.0, python3Packages.opensfm: update, cleanup
Date: Fri, 20 Feb 2026 05:42:52 +0000
Message-ID: <489592.rc2831487451@nixpkgs.nixlore.dev>
In-Reply-To: <489592.patch.2ea79917df87@nixpkgs.nixlore.dev>
References: <489592@nixpkgs.nixlore.dev> <489592.patch.2ea79917df87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489592#discussion_r2831487451
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/opensfm/default.nix b/pkgs/development/python-modules/opensfm/default.nix
> @@ -69,29 +60,28 @@ buildPythonPackage rec {
>      echo 'feature_type: SIFT' >> data/berlin/config.yaml
>      echo 'feature_type: HAHOG' >> data/lund/config.yaml
>  
> -    # make opensfm correctly import glog headers
> -    export CXXFLAGS=-DGLOG_USE_GLOG_EXPORT
> +    # nixpkgs provides opencv4 instead of opencv-python
> +    substituteInPlace pyproject.toml \
> +      --replace-fail '"opencv-python>=4.8.0",' ""

use pythonRelaxDeps
