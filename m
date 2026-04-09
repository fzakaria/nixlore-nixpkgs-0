From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] programs.nix-required-mounts.presets.zluda.enable: init
Date: Thu, 09 Apr 2026 17:49:14 +0000
Message-ID: <501095.rc3059684912@nixpkgs.nixlore.dev>
In-Reply-To: <501095.patch.10e5c485e489@nixpkgs.nixlore.dev>
References: <501095@nixpkgs.nixlore.dev> <501095.patch.10e5c485e489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501095#discussion_r3059684912
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/amdgpu.nix b/nixos/modules/services/hardware/amdgpu.nix
> @@ -40,30 +40,41 @@ in
> [...]
> -      enable = lib.mkDefault true;
> -      extraPackages = [
> -        pkgs.rocmPackages.clr
> -        pkgs.rocmPackages.clr.icd
> -      ];
> -    };
> -  };
> +      boot.initrd.kernelModules = lib.optional cfg.initrd.enable "amdgpu";

Nit: `optionals` is generally less error-prone than `optional`, and that's what the previous version had...
