From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.gstools-cython and python3Packages.pykrige: relax overly strict Cython dependency
Date: Sat, 06 Sep 2025 20:06:35 +0000
Message-ID: <440738.rc2328347885@nixpkgs.nixlore.dev>
In-Reply-To: <440738.patch.35f8d0153773@nixpkgs.nixlore.dev>
References: <440738@nixpkgs.nixlore.dev> <440738.patch.35f8d0153773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440738#discussion_r2328347885
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pykrige/default.nix b/pkgs/development/python-modules/pykrige/default.nix
> @@ -34,6 +34,8 @@ buildPythonPackage rec {
>    postPatch = ''
>      substituteInPlace pyproject.toml \
>        --replace-fail "numpy>=2.0.0rc1,<2.3; python_version >= '3.9'" "numpy>=2.0.0";
> +    substituteInPlace pyproject.toml \
> +      --replace-fail "Cython>=3.0.10,<3.1.0" "Cython>=3.1.0,<4.0.0"

```suggestion
    substituteInPlace pyproject.toml \
      --replace-fail "numpy>=2.0.0rc1,<2.3; python_version >= '3.9'" "numpy>=2.0.0" \
      --replace-fail "Cython>=3.0.10,<3.1.0" "Cython>=3.1.0,<4.0.0"
```
