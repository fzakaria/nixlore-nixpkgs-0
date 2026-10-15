From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] rocmPackages: 7.2.3 -> 10.1.0
Date: Thu, 15 Oct 2026 06:53:47 +0000
Message-ID: <573885.rc4279963728@nixpkgs.nixlore.dev>
In-Reply-To: <573885.patch.c6c3a29a5a2b@nixpkgs.nixlore.dev>
References: <573885@nixpkgs.nixlore.dev> <573885.patch.c6c3a29a5a2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573885#discussion_r4279963728
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/amdsmi/drm-mode-remove-color-ctm-3x4.patch b/pkgs/development/rocm-modules/amdsmi/drm-mode-remove-color-ctm-3x4.patch
> @@ -0,0 +1,37 @@
> [...]
> +Recent kernel/libdrm headers define struct drm_color_ctm_3x4, so the copy in
> +amdsmi's bundled include/libdrm/drm_mode.h fails with "redefinition of
> +'struct drm_color_ctm_3x4'". The struct is unused and not part of the amdsmi
> +public interface.
> +
> +Same fix as https://github.com/ROCm/amdsmi/pull/165, redone for ROCm 10,
> +where the bundled header moved from include/amd_smi/impl/amdgpu_drm.h to
> +include/libdrm/drm_mode.h.

https://github.com/ROCm/rocm-systems/blob/therock-10.1/projects/rocm-smi-lib/include/rocm_smi/amdgpu_drm.h#L1300 has the PR referenced struct.

https://github.com/ROCm/rocm-systems/blob/therock-10.1/projects/amdsmi/include/libdrm/drm_mode.h#L828 has a different struct from the referenced PR with the same name.

 ~all of this explanation is just a little off. Validate these patches changes are correct and fix the explanation.
