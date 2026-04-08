From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] programs.nix-required-mounts.presets.zluda.enable: init
Date: Wed, 08 Apr 2026 14:12:01 +0000
Message-ID: <501095.rc3051920249@nixpkgs.nixlore.dev>
In-Reply-To: <501095.rc3051649951@nixpkgs.nixlore.dev>
References: <501095@nixpkgs.nixlore.dev> <501095.rc3051649951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501095#discussion_r3051920249
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/amdgpu.nix b/nixos/modules/services/hardware/amdgpu.nix
> @@ -40,30 +40,40 @@ in
> [...]
> +          pkgs.rocmPackages.clr.icd
> +        ];
> +      };
> +    })
> +    (lib.mkIf cfg.zluda.enable {
> +      hardware.graphics = {
> +        enable = lib.mkDefault true;
> +        extraPackages = [ pkgs.zluda ];

totally makes sense.
