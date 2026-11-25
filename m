From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] liberaforms: init at 4.11.2; init NixOS module and test
Date: Wed, 25 Nov 2026 15:42:55 +0000
Message-ID: <568938.rc4697344493@nixpkgs.nixlore.dev>
In-Reply-To: <568938.patch.107849d55e2c@nixpkgs.nixlore.dev>
References: <568938@nixpkgs.nixlore.dev> <568938.patch.107849d55e2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568938#discussion_r4697344493
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/liberaforms/default.nix b/nixos/modules/services/networking/liberaforms/default.nix
> @@ -0,0 +1,152 @@
> [...]
> +      users.liberaforms = {
> +        isSystemUser = true;
> +        group = "liberaforms";
> +      };
> +      groups.liberaforms = { };
> +    };
> +
> +    networking.firewall.allowedTCPPorts = lib.mkIf cfg.openFirewall [ cfg.port ];

```suggestion
    networking.firewall.allowedTCPPorts = lib.mkIf (cfg.openFirewall && !cfg.reverseProxy.enable) [ cfg.port ];
```
