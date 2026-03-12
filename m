From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hardware/facter: better defaults for Intel graphics
Date: Thu, 12 Mar 2026 06:58:06 +0000
Message-ID: <498208.rc2922674799@nixpkgs.nixlore.dev>
In-Reply-To: <498208.patch.3fa3df38d353@nixpkgs.nixlore.dev>
References: <498208@nixpkgs.nixlore.dev> <498208.patch.3fa3df38d353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498208#discussion_r2922674799
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/facter/graphics/intel.nix b/nixos/modules/hardware/facter/graphics/intel.nix
> @@ -0,0 +1,77 @@
> [...]
> +    # Tell libva which driver to use
> +    environment.sessionVariables = {
> +      LIBVA_DRIVER_NAME = if isBroadwellOrNewer then "iHD" else "i965";
> +    };
> +
> +    # Enable GuC submission and HuC firmware for better performance
> +    # Only applies to i915 module (Sandy Bridge+)
> +    boot.kernelParams = lib.optionals needsI915 [ "i915.enable_guc=3" ];

Is this still needed with the xe? With the current condition this would be applied also when xe is used. the driver option above would make it more clear.
