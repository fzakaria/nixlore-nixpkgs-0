From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] rocmPackages: 7.2.3 -> 10.1.0
Date: Thu, 15 Oct 2026 01:02:19 +0000
Message-ID: <573885.rc4277912443@nixpkgs.nixlore.dev>
In-Reply-To: <573885.patch.5b5e802415ce@nixpkgs.nixlore.dev>
References: <573885@nixpkgs.nixlore.dev> <573885.patch.5b5e802415ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573885#discussion_r4277912443
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opensplat/package.nix b/pkgs/by-name/op/opensplat/package.nix
> @@ -81,6 +83,10 @@ stdenv'.mkDerivation (finalAttrs: {
>    ]
>    ++ lib.optionals rocmSupport [
>      rocmPackages.clr
> +    # ROCm 10's rocm_smi-config.cmake does find_dependency(PkgConfig) (rocm-smi-lib
> +    # now requires libdrm_amdgpu.pc), pulled in transitively via find_package(Torch)
> +    # -> Caffe2 LoadHIP -> rocm_smi, so pkg-config must be on the host path.

slop comment that isn't needed
