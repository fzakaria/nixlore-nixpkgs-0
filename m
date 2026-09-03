From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.shap: 0.50.0 -> 0.52.0; python3Packages.slicer: cleanup, fix
Date: Thu, 03 Sep 2026 16:49:27 +0000
Message-ID: <559496.rc3926706270@nixpkgs.nixlore.dev>
In-Reply-To: <559496.rc3926587088@nixpkgs.nixlore.dev>
References: <559496@nixpkgs.nixlore.dev> <559496.rc3926587088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559496#discussion_r3926706270
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/shap/default.nix b/pkgs/development/python-modules/shap/default.nix
> @@ -2,73 +2,81 @@
> [...]
>      slicer
>      tqdm
>    ];
>  
> -  pythonRelaxDeps = [
> -    "numba"
> -    "llvmlite"
> -  ];

On non-`x86_64-darwin` platforms they do not set any version bounds:
```
  'numba<0.63; sys_platform == "darwin" and platform_machine == "x86_64"',  # numba 0.63+ dropped macOS x86_64 wheels, see numba/numba#10187
  'numba; sys_platform != "darwin" or platform_machine != "x86_64"',
  'llvmlite<0.46; sys_platform == "darwin" and platform_machine == "x86_64"',  # llvmlite 0.46+ dropped macOS x86_64 wheels, see numba/numba#10187
  'llvmlite; sys_platform != "darwin" or platform_machine != "x86_64"',
```
https://github.com/shap/shap/blob/v0.52.0/pyproject.toml#L30-L33

Usually, we don't get over-careful when `pythonRelaxDeps` is not needed. I'd say we go without for now.
