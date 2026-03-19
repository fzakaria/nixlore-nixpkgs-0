From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hardware/facter: better defaults for Intel graphics
Date: Thu, 19 Mar 2026 10:50:18 +0000
Message-ID: <498208.rc2959220537@nixpkgs.nixlore.dev>
In-Reply-To: <498208.patch.3fa3df38d353@nixpkgs.nixlore.dev>
References: <498208@nixpkgs.nixlore.dev> <498208.patch.3fa3df38d353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498208#discussion_r2959220537
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/facter/graphics/intel.nix b/nixos/modules/hardware/facter/graphics/intel.nix
> @@ -0,0 +1,93 @@
> [...]
> +        if cfg.driver == "auto" then if isBroadwellOrNewer then "iHD" else "i965" else cfg.driver;
> +    };
> +
> +    # Enable GuC submission and HuC firmware for better performance
> +    boot.kernelParams = lib.optionals needsI915 [ "i915.enable_guc=3" ];
> +
> +    # Load Intel firmware blobs (needed for GPU acceleration)
> +    hardware.enableRedistributableFirmware = lib.mkDefault true;

Why load 10 other firmwares and not just linux-firmware?
