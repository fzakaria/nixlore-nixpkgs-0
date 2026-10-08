From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] python3Packages.openai: 2.53.0 -> 3.14.1
Date: Thu, 08 Oct 2026 04:28:18 +0000
Message-ID: <564353.rc4214660615@nixpkgs.nixlore.dev>
In-Reply-To: <564353.patch.aee70e87ff0a@nixpkgs.nixlore.dev>
References: <564353@nixpkgs.nixlore.dev> <564353.patch.aee70e87ff0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564353#discussion_r4214660615
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/imbalanced-learn/default.nix b/pkgs/development/python-modules/imbalanced-learn/default.nix
> @@ -34,6 +35,11 @@ buildPythonPackage rec {
>      setuptools-scm
>    ];
>  
> +  # upstream incorrectly says 0.15.dev0
> +  nativeBuildInputs = [
> +    pyprojectVersionPatchHook
> +  ];

```suggestion
  postPatch = ''
    echo '${version}' > imblearn/_version.py
  '';
```
because that file is read in https://github.com/scikit-learn-contrib/imbalanced-learn/blob/0.14.2/imblearn/_version.py
