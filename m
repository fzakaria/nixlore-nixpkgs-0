From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.rapidyaml: init at 0.15.2
Date: Thu, 23 Jul 2026 13:15:55 +0000
Message-ID: <544194.rc3638360266@nixpkgs.nixlore.dev>
In-Reply-To: <544194.patch.4435c085fafb@nixpkgs.nixlore.dev>
References: <544194@nixpkgs.nixlore.dev> <544194.patch.4435c085fafb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544194#discussion_r3638360266
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rapidyaml/default.nix b/pkgs/development/python-modules/rapidyaml/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +    swig
> +  ];
> +
> +  postPatch = ''
> +    # pyproject.toml lists "swig" as a Python build requirement (for PyPI installs),
> +    # but in Nix swig is a system binary on PATH, not a Python package. Remove it so
> +    # pypa/build's dependency check doesn't fail when using --no-isolation.
> +    sed -i '/"swig"/d' pyproject.toml

Please use substituteInPlace --replace-fail instead
