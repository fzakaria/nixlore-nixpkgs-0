From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.ydata-profiling: 4.16.1 -> 4.17.0
Date: Fri, 07 Nov 2025 18:32:07 +0000
Message-ID: <457898.rc2504939694@nixpkgs.nixlore.dev>
In-Reply-To: <457898.patch.c51b6785c98d@nixpkgs.nixlore.dev>
References: <457898@nixpkgs.nixlore.dev> <457898.patch.c51b6785c98d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457898#discussion_r2504939694
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ydata-profiling/default.nix b/pkgs/development/python-modules/ydata-profiling/default.nix
> @@ -31,20 +31,21 @@
> [...]
> -    hash = "sha256-gmMEW1aAwBar/xR22Wm98hbjP20ty3idvxfqCJ1uRGM=";
> +    hash = "sha256-5CGFchkXyhALiWRTNEvWsfU+hMXeL/geNO/5i5ZKcmg=";
>    };
> 
>    preBuild = ''
>      echo ${version} > VERSION
> +    substituteInPlace pyproject.toml \
> +      --replace-fail "setuptools>=72.0.0,<80.0.0" "setuptools" \

We cannot use pythonRelaxDeps hook here?
