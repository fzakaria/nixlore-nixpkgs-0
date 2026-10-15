From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] rocmPackages: 7.2.3 -> 10.1.0
Date: Thu, 15 Oct 2026 07:31:39 +0000
Message-ID: <573885.rc4280261123@nixpkgs.nixlore.dev>
In-Reply-To: <573885.patch.f9b059f43ce8@nixpkgs.nixlore.dev>
References: <573885@nixpkgs.nixlore.dev> <573885.patch.f9b059f43ce8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573885#discussion_r4280261123
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/clr/default.nix b/pkgs/development/rocm-modules/clr/default.nix
> @@ -212,6 +212,15 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>  
> +    # CLR 10.1 installs a distro-style ICD vendor file (bare "libamdocl64.so")
> +    # and an ld.so.conf.d snippet pointing at /opt/rocm/lib into $out/etc.
> +    # Neither works here, and the NixOS amdgpu module puts both $out and $icd
> +    # into hardware.graphics.extraPackages, so the vendor file would collide
> +    # with the one $icd provides below. Remove them; rmdir fails loudly if a
> +    # future release adds anything else under $out/etc.
> +    rm $out/etc/OpenCL/vendors/amdocl64.icd $out/etc/ld.so.conf.d/10-rocm-opencl.conf

To facilitate maintenance update the comment to point at the upstream issue and drop most of the slop. opencl cmake code that introduces the files: https://github.com/ROCm/rocm-systems/blob/therock-10.1/projects/clr/opencl/CMakeLists.txt#L124-L143. The change was introduced more that a year ago.
