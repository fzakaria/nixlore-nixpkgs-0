From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.py-key-value-aio: drop pytest-xdist due to test crashes
Date: Wed, 28 Jan 2026 20:20:11 +0000
Message-ID: <484275.rc2738458078@nixpkgs.nixlore.dev>
In-Reply-To: <484275.patch.ab99ecdf5395@nixpkgs.nixlore.dev>
References: <484275@nixpkgs.nixlore.dev> <484275.patch.ab99ecdf5395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484275#discussion_r2738458078
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/py-key-value-aio/default.nix b/pkgs/development/python-modules/py-key-value-aio/default.nix
> @@ -81,6 +80,14 @@ buildPythonPackage (finalAttrs: {
> [...]
> +    substituteInPlace pyproject.toml \
> +      --replace-fail \
> +        '"-n=auto",' \
> +        ""
> +    substituteInPlace pyproject.toml \
> +      --replace-fail \
> +        '"--dist=loadfile",' \
> +        ""

```suggestion
  ''
  # Tests fail when using pytest-xdist ('Worker crashes')
  # https://github.com/strawgate/py-key-value/issues/266
  + ''
    substituteInPlace pyproject.toml \
      --replace-fail \
        '"-n=auto",' \
        ""
    substituteInPlace pyproject.toml \
      --replace-fail \
        '"--dist=loadfile",' \
        ""
```
