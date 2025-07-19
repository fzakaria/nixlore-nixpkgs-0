From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_python313Packages.dbus-deviation:_remove_unused?= =?utf-8?q?_setuptools=5Fgit_dep,_m=E2=80=A6?=
Date: Sat, 19 Jul 2025 09:50:25 +0000
Message-ID: <426621.rc2217261958@nixpkgs.nixlore.dev>
In-Reply-To: <426621.patch.203e523ab708@nixpkgs.nixlore.dev>
References: <426621@nixpkgs.nixlore.dev> <426621.patch.203e523ab708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426621#discussion_r2217261958
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dbus-deviation/default.nix b/pkgs/development/python-modules/dbus-deviation/default.nix
> @@ -18,15 +17,13 @@ buildPythonPackage rec {
>    };
>  
>    postPatch = ''
> -    sed -i "/'sphinx',/d" setup.py
> +    substituteInPlace setup.py \
> +      --replace "'setuptools_git >= 0.3'," "" \
> +      --replace "'sphinx'," ""

```suggestion
    substituteInPlace setup.py \
      --replace-fail "'setuptools_git >= 0.3'," "" \
      --replace-fail "'sphinx'," ""
```
