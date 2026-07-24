From: "jherland" <jherland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.rapidyaml: init at 0.15.2
Date: Fri, 24 Jul 2026 13:54:22 +0000
Message-ID: <544194.rc3645813234@nixpkgs.nixlore.dev>
In-Reply-To: <544194.rc3638368194@nixpkgs.nixlore.dev>
References: <544194@nixpkgs.nixlore.dev> <544194.rc3638368194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544194#discussion_r3645813234
X-GitHub-Login: jherland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rapidyaml/default.nix b/pkgs/development/python-modules/rapidyaml/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +    setuptools-git
> +    swig
> +  ];
> +
> +  postPatch = ''
> +    # pyproject.toml lists "swig" as a Python build requirement (for PyPI installs),
> +    # but in Nix swig is a system binary on PATH, not a Python package. Remove it so
> +    # pypa/build's dependency check doesn't fail when using --no-isolation.

Indeed, the Nix `swig` package is built directly from upstream at https://github.com/swig/swig, whereas the `swig` package on PyPI is built from https://github.com/nightlark/swig-pypi. I doubt it is worthwhile to package the latter in Nix, just to avoid this patch here.
