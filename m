From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zensical: init at 0.0.15
Date: Sun, 09 Nov 2025 18:59:07 +0000
Message-ID: <460052.rc2508260266@nixpkgs.nixlore.dev>
In-Reply-To: <460052.patch.c254e73904c0@nixpkgs.nixlore.dev>
References: <460052@nixpkgs.nixlore.dev> <460052.patch.c254e73904c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460052#discussion_r2508260266
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zensical/package.nix b/pkgs/by-name/ze/zensical/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    rustPlatform.maturinBuildHook
> +    rustPlatform.cargoSetupHook
> +  ];
> +
> +  propagatedBuildInputs = with python3Packages; [

forgot one: for Python packages we put pythonic deps in `build-system` (Setuptools, Hatchling) and `dependencies` (libraries) (yes, the same names as in pyproject.toml), separate from `nativeBuildInputs` and `propagatedBuildInputs` respectively. since this list has only Python packages, just rename the attr name
```suggestion
  dependencies = with python3Packages; [
```
