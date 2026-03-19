From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hardware/facter: better defaults for Intel graphics
Date: Thu, 19 Mar 2026 10:52:36 +0000
Message-ID: <498208.rc2959235694@nixpkgs.nixlore.dev>
In-Reply-To: <498208.patch.3fa3df38d353@nixpkgs.nixlore.dev>
References: <498208@nixpkgs.nixlore.dev> <498208.patch.3fa3df38d353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498208#discussion_r2959235694
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/facter/graphics/intel.nix b/nixos/modules/hardware/facter/graphics/intel.nix
> @@ -0,0 +1,93 @@
> [...]
> +    # Tell libva which driver to use
> +    environment.sessionVariables = {
> +      LIBVA_DRIVER_NAME =
> +        if cfg.driver == "auto" then if isBroadwellOrNewer then "iHD" else "i965" else cfg.driver;
> +    };
> +
> +    # Enable GuC submission and HuC firmware for better performance
> +    boot.kernelParams = lib.optionals needsI915 [ "i915.enable_guc=3" ];

Setting enable_guc for any intel hardware is problematic and causes warnings in dmesg. This setting depends on the hardware family you have and some recommend it with 2, others with 3, while others break things. https://github.com/search?q=repo%3ANixOS%2Fnixos-hardware%20enable_guc&type=code
