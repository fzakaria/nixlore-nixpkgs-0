From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] snapcraft: 8.10.2 -> 8.11.2
Date: Tue, 02 Sep 2025 19:07:33 +0000
Message-ID: <437557.rc2316930889@nixpkgs.nixlore.dev>
In-Reply-To: <437557.patch.ca9a00feb850@nixpkgs.nixlore.dev>
References: <437557@nixpkgs.nixlore.dev> <437557.patch.ca9a00feb850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437557#discussion_r2316930889
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sn/snapcraft/package.nix b/pkgs/by-name/sn/snapcraft/package.nix
> @@ -59,6 +59,8 @@ python312Packages.buildPythonApplication rec {
>        --replace-fail 'arch_linker_path = Path(arch_config.dynamic_linker)' \
>        'return str(Path("${glibc}/lib/ld-linux-x86-64.so.2"))'
> 
> +    substituteInPlace pyproject.toml --replace-fail 'setuptools>=69.0,<80.9.0' 'setuptools'
> +
>      substituteInPlace pyproject.toml --replace-fail 'gnupg' 'python-gnupg'

```suggestion
    substituteInPlace pyproject.toml \
      --replace-fail 'setuptools>=69.0,<80.9.0' 'setuptools' \
      --replace-fail 'gnupg' 'python-gnupg'
```
