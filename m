From: "MarcelCoding" <MarcelCoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ifstate: init at 2.0.0
Date: Tue, 19 Aug 2025 23:11:10 +0000
Message-ID: <431047.rc2286577512@nixpkgs.nixlore.dev>
In-Reply-To: <431047.rc2286541503@nixpkgs.nixlore.dev>
References: <431047@nixpkgs.nixlore.dev> <431047.rc2286541503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431047#discussion_r2286577512
X-GitHub-Login: MarcelCoding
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

The user is able to execute `ifstatecli check` without explicitly referencing the config from the store. Additionally, it may help by debugging because you don't have to `systemctl cat ifstate` to get to the generated config file. (I would not even know how to do this with the initrd unit.)

`ifstatecli check` is something like a dry run which displays which changes would be made.
