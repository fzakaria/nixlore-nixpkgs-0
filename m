From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hardware/facter: better defaults for Intel graphics
Date: Thu, 12 Mar 2026 08:38:37 +0000
Message-ID: <498208.rc2923075309@nixpkgs.nixlore.dev>
In-Reply-To: <498208.rc2922692574@nixpkgs.nixlore.dev>
References: <498208@nixpkgs.nixlore.dev> <498208.rc2922692574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498208#discussion_r2923075309
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/facter/graphics/intel.nix b/nixos/modules/hardware/facter/graphics/intel.nix
> @@ -0,0 +1,77 @@
> [...]
> +    enable = lib.mkEnableOption "Enable the Intel Graphics module" // {
> +      default = hasIntelGpu;
> +      defaultText = "hardware dependent";
> +    };
> +  };
> +
> +  config = lib.mkIf (config.hardware.facter.reportPath != null && cfg.enable) {
> +    services.xserver.videoDrivers = [ "modesetting" ];

Isn't enough with the option above?

You can set: `hardware.facter.detected.graphics.intel = false` and add your custom config if you want. Isn't that enough?
