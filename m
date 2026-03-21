From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.slh-dsa: fix build
Date: Sat, 21 Mar 2026 22:00:28 +0000
Message-ID: <501442.rc2970354894@nixpkgs.nixlore.dev>
In-Reply-To: <501442.patch.cd309a70a77e@nixpkgs.nixlore.dev>
References: <501442@nixpkgs.nixlore.dev> <501442.patch.cd309a70a77e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501442#discussion_r2970354894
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

  nativeCheckInputs = [
    pytestCheckHook
  ];
  
```

Unrelated to this change, but it would be cool if we ran tests. :)
