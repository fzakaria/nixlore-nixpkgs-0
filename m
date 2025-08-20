From: "liske" <liske@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ifstate: init at 2.0.0
Date: Wed, 20 Aug 2025 04:44:29 +0000
Message-ID: <431047.rc2286967160@nixpkgs.nixlore.dev>
In-Reply-To: <431047.rc2286541503@nixpkgs.nixlore.dev>
References: <431047@nixpkgs.nixlore.dev> <431047.rc2286541503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431047#discussion_r2286967160
X-GitHub-Login: liske
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ifstate.nix b/nixos/modules/services/networking/ifstate.nix
> @@ -0,0 +1,306 @@
> [...]
> +      environment.etc = {
> +        "ifstate/ifstate.initrd.yaml".source =
> +          settingsFormat.generate "ifstate.initrd.yaml" initrdCfg.settings
> +            initrdCfg.package;
> +        "ifstate/ifstate.initrd-cleanup.yaml".source =
> +          settingsFormat.generate "ifstate.initrd-cleanup.yaml" initrdCfg.cleanupSettings
> +            initrdCfg.package;
> +      };

This also simplifies restoring the target configuration by just running `ifstatecli apply` if (unintended) changes have been made to the running IP configuration in the kernel.
