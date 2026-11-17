From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] liberaforms: init at 4.11.2; init NixOS module and test
Date: Tue, 17 Nov 2026 07:36:53 +0000
Message-ID: <568938.rc4596628319@nixpkgs.nixlore.dev>
In-Reply-To: <568938.patch.107849d55e2c@nixpkgs.nixlore.dev>
References: <568938@nixpkgs.nixlore.dev> <568938.patch.107849d55e2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568938#discussion_r4596628319
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/liberaforms/default.nix b/nixos/modules/services/networking/liberaforms/default.nix
> @@ -0,0 +1,145 @@
> [...]
> +        isSystemUser = true;
> +        group = "liberaforms";
> +      };
> +      groups.liberaforms = { };
> +    };
> +
> +    networking.firewall.allowedTCPPorts = lib.mkIf cfg.openFirewall [ cfg.port ];
> +    networking.firewall.allowedUDPPorts = lib.mkIf cfg.openFirewall [ cfg.port ];

Why UDP port is opened here ?
