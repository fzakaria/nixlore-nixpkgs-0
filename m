From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/facter: add Intel IPU6 camera support
Date: Wed, 17 Dec 2025 15:37:10 +0000
Message-ID: <466808.rc2627553673@nixpkgs.nixlore.dev>
In-Reply-To: <466808.rc2592693478@nixpkgs.nixlore.dev>
References: <466808@nixpkgs.nixlore.dev> <466808.rc2592693478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466808#discussion_r2627553673
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/facter/camera/ipu6.nix b/nixos/modules/hardware/facter/camera/ipu6.nix
> @@ -0,0 +1,115 @@
> [...]
> +      isKernel6_16 = config.boot.kernelPackages.kernel.version == "6.16";
> +      inherit (detected.camera) ipu6;
> +    in
> +    lib.optional (isKernel6_16 && ipu6.enable) ''
> +      A regression bug can occur when combining ipu6 with kernel version 6.16.
> +      This will most likely prevent your system from properely suspending or shutting down.
> +      For more information see: https://github.com/intel/ipu6-drivers/issues/372
> +    '';

Updated.
