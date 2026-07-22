From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/moonshine: init
Date: Wed, 22 Jul 2026 14:04:15 +0000
Message-ID: <544393.rc3630871994@nixpkgs.nixlore.dev>
In-Reply-To: <544393.patch.26523b4c828f@nixpkgs.nixlore.dev>
References: <544393@nixpkgs.nixlore.dev> <544393.patch.26523b4c828f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544393#discussion_r3630871994
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/moonshine.nix b/nixos/modules/services/networking/moonshine.nix
> @@ -0,0 +1,180 @@
> [...]
> +    boot.kernelModules = [
> +      "uinput"
> +      "uhid"
> +    ];
> +
> +    # Make the implicit WSI Vulkan layer available to launched applications.
> +    hardware.graphics.enable = lib.mkDefault true;
> +    hardware.graphics.extraPackages = [ cfg.package ];

Probably want to collapse this into 
``` nix
hardware.graphics = {
  enable = lib.mkDefault true;
  extraPackages = [ cfg.package ];
};
```
