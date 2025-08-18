From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hid-fanatecff: Init at 0.2.2
Date: Mon, 18 Aug 2025 10:07:18 +0000
Message-ID: <434560.rc2281940242@nixpkgs.nixlore.dev>
In-Reply-To: <434560.patch.ea3e190c7ef0@nixpkgs.nixlore.dev>
References: <434560@nixpkgs.nixlore.dev> <434560.patch.ea3e190c7ef0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434560#discussion_r2281940242
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/hid-fanatecff.nix b/nixos/modules/hardware/hid-fanatecff.nix
> @@ -0,0 +1,27 @@
> [...]
> +      Enables Linux kernel driver that aims to add support for Fanatec devices.
> +    '';
> +  };
> +
> +  config = mkIf cfg.enable {
> +    boot = {
> +      extraModulePackages = [ hid-fanatecff ];
> +      kernelModules = [ "hid-fanatec" ];

It doesn't get loaded automatically when required?
