From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jinja2-cli: 0.8.2 -> 1.0.0
Date: Wed, 18 Feb 2026 21:40:04 +0000
Message-ID: <477993.rc2824594678@nixpkgs.nixlore.dev>
In-Reply-To: <477993.patch.21a27bb6b699@nixpkgs.nixlore.dev>
References: <477993@nixpkgs.nixlore.dev> <477993.patch.21a27bb6b699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477993#discussion_r2824594678
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ji/jinja2-cli/package.nix b/pkgs/by-name/ji/jinja2-cli/package.nix
> @@ -5,28 +5,29 @@
> [...]
> 
> -  nativeBuildInputs = [
> -    python3.pkgs.setuptools
> -    python3.pkgs.wheel
> -  ];
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace-fail 'uv_build>=0.9.21,<0.10.0' 'uv_build>=0.9.9,<0.10.0'

```suggestion
      --replace-fail 'uv_build>=0.9.21,<0.10.0' 'uv_build'
```
I think it's better to remove the version constraint on uv_build directly. The build of jinja2-cli won't fail if the uv-build package is updated in nixpkgs.
