From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/crab-hole: Add `openFirewall` option to `services.crab-hole`
Date: Thu, 23 Jul 2026 22:40:05 +0000
Message-ID: <545002.rc3641833146@nixpkgs.nixlore.dev>
In-Reply-To: <545002.patch.6718b04e1356@nixpkgs.nixlore.dev>
References: <545002@nixpkgs.nixlore.dev> <545002.patch.6718b04e1356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545002#discussion_r3641833146
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/crab-hole.nix b/nixos/modules/services/networking/crab-hole.nix
> @@ -170,6 +176,13 @@ in
> [...]
>      };
> +
> +    networking.firewall = lib.mkMerge [
> +      (mkIf cfg.openFirewall {
> +        allowedUDPPorts = [ 53 ];
> +        allowedTCPPorts = [ 53 ];
> +      })
> +    ];

```suggestion
    networking.firewall = mkIf cfg.openFirewall {
      allowedUDPPorts = [ 53 ];
      allowedTCPPorts = [ 53 ];
    };
```
pihole used `lib.mkMerge` because it had `cfg.openFirewallDHCP` and `cfg.openFirewallWebserver` as well, you only have `cfg.openFirewall` and aren't actually merging anything
