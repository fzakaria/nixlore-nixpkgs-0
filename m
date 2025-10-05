From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/eduvpn: init
Date: Sun, 05 Oct 2025 00:13:32 +0000
Message-ID: <442485.rc2404215437@nixpkgs.nixlore.dev>
In-Reply-To: <442485.patch.b1119a99aa1e@nixpkgs.nixlore.dev>
References: <442485@nixpkgs.nixlore.dev> <442485.patch.b1119a99aa1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442485#discussion_r2404215437
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/eduvpn.nix b/nixos/modules/programs/eduvpn.nix
> @@ -0,0 +1,56 @@
> [...]
> +    environment.systemPackages = [ cfg.package ];
> +    networking.networkmanager.enable = true; # eduVPN requires NetworkManager
> +
> +    networking.firewall = mkIf cfg.wireguard.enable {
> +      checkReversePath = false;
> +    };
> +    programs.openvpn3.enable = cfg.openvpn.enable;
> +    networking.networkmanager.plugins = optionals cfg.openvpn.enable [ cfg.plugin.package ];

Maybe this was supposed to be `cfg.openvpn.package` and not `plugin`?
