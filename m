From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] charset-normalizer: fix build with pypy
Date: Tue, 16 Sep 2025 15:13:02 +0000
Message-ID: <435696.rc2352843659@nixpkgs.nixlore.dev>
In-Reply-To: <435696.patch.759bde0737f8@nixpkgs.nixlore.dev>
References: <435696@nixpkgs.nixlore.dev> <435696.patch.759bde0737f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435696#discussion_r2352843659
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/charset-normalizer/default.nix b/pkgs/development/python-modules/charset-normalizer/default.nix
> @@ -23,12 +24,12 @@ buildPythonPackage rec {
> [...]
>      setuptools
>      setuptools-scm
> -  ];
> +  ]
> +  ++ lib.optionals (!isPyPy) [ mypy ];
>  
> -  env.CHARSET_NORMALIZER_USE_MYPYC = "1";
> +  env.CHARSET_NORMALIZER_USE_MYPYC = !isPyPy;

This must be 0 or 1 as string and that booleans are converted to 1 or 0 is just coincidence but anyhow, the fix was already included #432848
