From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.torch: 2.7.1 -> 2.8.0
Date: Sat, 30 Aug 2025 14:04:27 +0000
Message-ID: <431973.rc2311956062@nixpkgs.nixlore.dev>
In-Reply-To: <431973.patch.ab2d7e401689@nixpkgs.nixlore.dev>
References: <431973@nixpkgs.nixlore.dev> <431973.patch.ab2d7e401689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431973#discussion_r2311956062
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/source/default.nix b/pkgs/development/python-modules/torch/source/default.nix
> @@ -334,20 +365,18 @@ buildPythonPackage rec {
> [...]
> -      --replace "set(ROCM_PATH \$ENV{ROCM_PATH})" \
> -        "set(ROCM_PATH \$ENV{ROCM_PATH})''\nset(ROCM_VERSION ${lib.concatStrings (lib.intersperse "0" (lib.splitVersion rocmPackages.clr.version))})"
> +      --replace-fail \
> +        "set(ROCM_PATH \$ENV{ROCM_PATH})" \
> +        "set(ROCM_PATH \$ENV{ROCM_PATH})''\nset(ROCM_VERSION ${lib.concatStrings (lib.intersperse "0" (lib.splitVersion rocmPackages.clr.version))})" \
> +      --replace-fail \
> +        "find_package(rocm-core CONFIG)" \
> +        ""

```suggestion
   # Workaround cmake error //include does not exist! in rocm-core-config.cmake
   # Removing the call falls back to hip_version. Can likely be removed after ROCm 6.4 bump
   substituteInPlace cmake/public/LoadHIP.cmake \
      --replace-fail \
        "find_package(rocm-core CONFIG)" \
        ""
```
