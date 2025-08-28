From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyinterp: init at 2025.8.1
Date: Thu, 28 Aug 2025 21:46:45 +0000
Message-ID: <437926.rc2308621197@nixpkgs.nixlore.dev>
In-Reply-To: <437926.patch.2fc384a4b6ab@nixpkgs.nixlore.dev>
References: <437926@nixpkgs.nixlore.dev> <437926.patch.2fc384a4b6ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437926#discussion_r2308621197
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyinterp/default.nix b/pkgs/development/python-modules/pyinterp/default.nix
> @@ -0,0 +1,105 @@
> [...]
> +    hash = "sha256-9DZIPiqt0JbadeGIkVrg+XuPu4XfVlHm36sBKZ2G7ww=";
> +  };
> +
> +  # Remove the git submodule link to pybind11, patch setup.py build backend and version information
> +  postPatch = ''
> +    if [ -d third_party/pybind11 ]; then
> +      rm -rf third_party/pybind11
> +    fi

Why making this conditional? Just let it fail if the directory is not present.
