From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pterodactyl-panel: init at 1.15.1, pterodactyl-wings: init at 1.13.3, nixos/pterodactyl-{panel, wings}: init
Date: Fri, 19 Dec 2025 14:54:02 +0000
Message-ID: <456521.rc2635348670@nixpkgs.nixlore.dev>
In-Reply-To: <456521.patch.b4ae554d4de8@nixpkgs.nixlore.dev>
References: <456521@nixpkgs.nixlore.dev> <456521.patch.b4ae554d4de8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456521#discussion_r2635348670
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/pterodactyl-panel.nix b/nixos/modules/services/web-apps/pterodactyl-panel.nix
> @@ -0,0 +1,674 @@
> [...]
> +    '';
> +  };
> +
> +  pterodactylCli = pkgs.writeShellApplication {
> +    name = "pterodactyl-cli";
> +    runtimeInputs = [ cfg.phpPackage ];
> +    text = ''
> +      cd ${cfg.rootDir}

The option `cfg.rootDir` is used here, but not defined anywhere. I think you probably meant `cfg.dataDir` :)
