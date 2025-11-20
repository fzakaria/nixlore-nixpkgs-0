From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.netaddr: fix static build
Date: Thu, 20 Nov 2025 01:25:59 +0000
Message-ID: <441076.rc2544035794@nixpkgs.nixlore.dev>
In-Reply-To: <441076.patch.4dfe73957680@nixpkgs.nixlore.dev>
References: <441076@nixpkgs.nixlore.dev> <441076.patch.4dfe73957680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441076#discussion_r2544035794
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/netaddr/default.nix b/pkgs/development/python-modules/netaddr/default.nix
> @@ -12,26 +12,35 @@ buildPythonPackage rec {
> [...]
> -  nativeBuildInputs = [ setuptools ];
> +  # Test suite uses internal packaging._musllinux module to detect libc flavor. The module assumes
> +  # the python executable is dynamically linked - it then attempts to parse linked library name to
> +  # detect musl. It won't work on a static build.
> +  postPatch =
> +    if (stdenv.targetPlatform.isMusl && stdenv.targetPlatform.isStatic) then
> +      ''
> +        sed -i "s/IS_MUSL = .*/IS_MUSL = True/" netaddr/tests/__init__.py

What about using `substituteInPlace` or converting it to a patch? Currently `sed` would silently ignore this if upstream changes it.

```suggestion
        substituteInPlace netaddr/tests/__init__.py \
          --replace-fail "IS_MUSL = _get_musl_version(sys.executable) is not None" "IS_MUSL = True"
```
