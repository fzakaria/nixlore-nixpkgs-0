From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.slh-dsa: fix build
Date: Sat, 21 Mar 2026 21:58:57 +0000
Message-ID: <501442.rc2970352082@nixpkgs.nixlore.dev>
In-Reply-To: <501442.patch.cd309a70a77e@nixpkgs.nixlore.dev>
References: <501442@nixpkgs.nixlore.dev> <501442.patch.cd309a70a77e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501442#discussion_r2970352082
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/slh-dsa/default.nix b/pkgs/development/python-modules/slh-dsa/default.nix
> @@ -16,7 +16,12 @@ buildPythonPackage rec {
> [...]
>  
> -  build-system = [ pdm-backend ];
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace-fail '"mypy>=1.10.1",' ""
> +  '';
> +
> +  build-system = [ setuptools ];

```suggestion
  env.SLHDSA_BUILD_OPTIMIZED = "1";

  build-system = [
    setuptools
    mypy
  ];
```

Any reason not to just do the optimized build with mypyc?
