From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.torch: 2.7.1 -> 2.8.0
Date: Fri, 29 Aug 2025 23:58:33 +0000
Message-ID: <431973.rc2311683150@nixpkgs.nixlore.dev>
In-Reply-To: <431973.rc2311667622@nixpkgs.nixlore.dev>
References: <431973@nixpkgs.nixlore.dev> <431973.rc2311667622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431973#discussion_r2311683150
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/source/default.nix b/pkgs/development/python-modules/torch/source/default.nix
> @@ -334,20 +358,18 @@ buildPythonPackage rec {
> [...]
> -      --replace "set(ROCM_PATH \$ENV{ROCM_PATH})" \
> -        "set(ROCM_PATH \$ENV{ROCM_PATH})''\nset(ROCM_VERSION ${lib.concatStrings (lib.intersperse "0" (lib.splitVersion rocmPackages.clr.version))})"
> +      --replace-fail \
> +        "set(ROCM_PATH \$ENV{ROCM_PATH})" \
> +        "set(ROCM_PATH \$ENV{ROCM_PATH})''\nset(ROCM_VERSION ${lib.concatStrings (lib.intersperse "0" (lib.splitVersion rocmPackages.clr.version))})" \
> +      --replace-fail \
> +        "find_package(rocm-core CONFIG)" \
> +        ""

Turns out we can drop the ROCM_VERSION change entirely and don't need to add an env var.

I think this was working around the rocm version header being broken in an earlier iteration of nixpkgs rocm (6.0?), and hasn't been needed since rocmPackages.clr learned to include a proper version header.

Test with the version patch dropped:

```
python3.13-torch> hip VERSION: 6.3.42134
python3.13-torch> -- Reading ROCM version from: /nix/store/6j8iah88is5dpqpyq32bppm3r6h56qw6-clr-6.3.3/include/rocm-core/rocm_version.h
python3.13-torch> -- Content:
python3.13-torch> 
python3.13-torch> ***** ROCm version from rocm_version.h ****
python3.13-torch> 
python3.13-torch> ROCM_VERSION_DEV: 6.3.3
python3.13-torch> ROCM_VERSION_DEV_MAJOR: 6
python3.13-torch> ROCM_VERSION_DEV_MINOR: 3
python3.13-torch> ROCM_VERSION_DEV_PATCH: 3
python3.13-torch> ROCM_VERSION_DEV_INT:   60303
python3.13-torch> HIP_VERSION_MAJOR: 6
python3.13-torch> HIP_VERSION_MINOR: 3
python3.13-torch> TORCH_HIP_VERSION: 603
```
