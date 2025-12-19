From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libparse-python: init at 0-unstable-2025-12-15
Date: Fri, 19 Dec 2025 09:10:41 +0000
Message-ID: <471693.rc2634303900@nixpkgs.nixlore.dev>
In-Reply-To: <471693.patch.3c05bbcfd5d0@nixpkgs.nixlore.dev>
References: <471693@nixpkgs.nixlore.dev> <471693.patch.3c05bbcfd5d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471693#discussion_r2634303900
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/libparse-python/package.nix b/pkgs/development/python-modules/libparse-python/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "librelane";
> +    repo = "libparse-python";
> +    rev = "ff5b26d";
> +    hash = "sha256-kNCLxr5FKqXzpbKF4ogoFdthLI4S/3r9QxT5DXSVziw=";
> +  };

Use the full commit hash for better reproducibility and fetch submodules, so we don't have to patch `yosys` anymore.


```suggestion
  src = fetchFromGitHub {
    owner = "librelane";
    repo = "libparse-python";
    rev = "ff5b26da3d66affb60696fd6c4af7f8726729c8c";
    hash = "sha256-H2UHh5RbxJ65yTbLybCEanl5qA4o0e/0rAQKmIhvXeQ=";
    fetchSubmodules = true;
  };
```
