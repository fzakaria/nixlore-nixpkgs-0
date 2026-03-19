From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hardware/facter: better defaults for Intel graphics
Date: Thu, 19 Mar 2026 11:01:29 +0000
Message-ID: <498208.rc2959286213@nixpkgs.nixlore.dev>
In-Reply-To: <498208.patch.3fa3df38d353@nixpkgs.nixlore.dev>
References: <498208@nixpkgs.nixlore.dev> <498208.patch.3fa3df38d353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498208#discussion_r2959286213
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/facter/graphics/intel.nix b/nixos/modules/hardware/facter/graphics/intel.nix
> @@ -0,0 +1,93 @@
> [...]
> +      with pkgs;
> +      if isBroadwellOrNewer then
> +        [ intel-media-driver ]
> +        ++ lib.optionals isXeGraphics [
> +          # QSV/VPL runtime for Tiger Lake+
> +          vpl-gpu-rt
> +          # OpenCL (NEO) for Xe GPUs
> +          intel-compute-runtime

the xe condition for intel-compute-runtime is wrong. It works for all and dependent on the gen we need this or the legacy package https://github.com/NixOS/nixpkgs/blob/a2eb67c49b531523f5a32f922f8f943e2df950ea/nixos/doc/manual/configuration/gpu-accel.chapter.md#intel-sec-gpu-accel-opencl-intel
