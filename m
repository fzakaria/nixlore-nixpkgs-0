From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pterodactyl-panel: init at 1.15.1, pterodactyl-wings: init at 1.13.3, nixos/pterodactyl-{panel, wings}: init
Date: Tue, 18 Aug 2026 16:15:22 +0000
Message-ID: <456521.rc3805899977@nixpkgs.nixlore.dev>
In-Reply-To: <456521.patch.b4ae554d4de8@nixpkgs.nixlore.dev>
References: <456521@nixpkgs.nixlore.dev> <456521.patch.b4ae554d4de8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456521#discussion_r3805899977
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/pterodactyl-panel.nix b/nixos/modules/services/web-apps/pterodactyl-panel.nix
> @@ -0,0 +1,748 @@
> [...]
> +      default = "/var/lib/pterodactyl-panel";
> +      description = "The root directory where all of the panel's data is stored";
> +    };
> +
> +    app = {
> +      name = lib.mkOption {
> +        type = lib.types.str;
> +        default = "Pterodactyl";

If we don't _have_ to set some of these values maybe we shouldn't and just let it default in-code? 🤷 

https://github.com/pterodactyl/panel/blob/113ea43d0d48f48d567c9d91e4a7d5b5bb8876e3/config/app.php#L26

I guess it does give us full control so if upstream does change we can do a stateVersion switch or something or throw an error if things change
