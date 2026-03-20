From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.celery-types: fix build
Date: Fri, 20 Mar 2026 10:27:03 +0000
Message-ID: <501419.rc2965005861@nixpkgs.nixlore.dev>
In-Reply-To: <501419.patch.b7ce13651913@nixpkgs.nixlore.dev>
References: <501419@nixpkgs.nixlore.dev> <501419.patch.b7ce13651913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501419#discussion_r2965005861
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/celery-types/default.nix b/pkgs/development/python-modules/celery-types/default.nix
> @@ -17,7 +17,12 @@ buildPythonPackage rec {
> [...]
> 
> -  nativeBuildInputs = [ poetry-core ];
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace-fail "uv_build>=0.9.18,<0.10.0" "uv_build"
> +  '';
> +
> +  nativeBuildInputs = [ uv-build ];

```suggestion
  build-system = [ uv-build ];
```
