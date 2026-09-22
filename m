From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.dask-glm: fixes
Date: Tue, 22 Sep 2026 04:01:17 +0000
Message-ID: <565343.rc4068349347@nixpkgs.nixlore.dev>
In-Reply-To: <565343.rc4066098128@nixpkgs.nixlore.dev>
References: <565343@nixpkgs.nixlore.dev> <565343.rc4066098128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565343#discussion_r4068349347
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dask-ml/default.nix b/pkgs/development/python-modules/dask-ml/default.nix
> @@ -73,6 +73,12 @@ buildPythonPackage rec {
>      pytestCheckHook
>    ];
>  
> +  # Meant as informational warnings, but treated as errors
> +  pytestFlags = [
> +    "-W ignore::sklearn.exceptions.SkipTestWarning"
> +    "-W ignore::pandas.errors.Pandas4Warning"

The space is allowed (it seems more readable to me, but I've changed it as you asked)
