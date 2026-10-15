From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] rocmPackages: 7.2.3 -> 10.1.0
Date: Thu, 15 Oct 2026 01:03:23 +0000
Message-ID: <573885.rc4277917736@nixpkgs.nixlore.dev>
In-Reply-To: <573885.patch.5680940d9e48@nixpkgs.nixlore.dev>
References: <573885@nixpkgs.nixlore.dev> <573885.patch.5680940d9e48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573885#discussion_r4277917736
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/source/default.nix b/pkgs/development/python-modules/torch/source/default.nix
> @@ -639,6 +636,13 @@ buildPythonPackage.override { inherit stdenv; } (finalAttrs: {
> [...]
>      rocmtoolkit_joined
>      rocmPackages.clr # Added separately so setup hook applies
> +    # ROCm 10's rocm-smi exports a rocm_smi-config.cmake that does
> +    # pkg_check_modules(_ROCM_SMI_DRM REQUIRED libdrm) (its public headers pull in
> +    # libdrm/drm.h via kfd_ioctl.h). rocm-smi propagates libdrm, but torch consumes
> +    # it through the rocmtoolkit_joined symlinkJoin, which drops propagatedBuildInputs
> +    # -> libdrm.pc is off PKG_CONFIG_PATH and torch's LoadHIP find_package(rocm_smi)
> +    # fails at configure. Add libdrm directly so the pkg-config hook finds libdrm.pc.

unneeded slop comment
