From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/home-assistant: open sonos component specific ports when in use and openFirewall is true
Date: Thu, 07 May 2026 17:30:25 +0000
Message-ID: <497705.rc3203467286@nixpkgs.nixlore.dev>
In-Reply-To: <497705.patch.02080bb9b191@nixpkgs.nixlore.dev>
References: <497705@nixpkgs.nixlore.dev> <497705.patch.02080bb9b191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497705#discussion_r3203467286
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/home-assistant.nix b/nixos/modules/services/home-automation/home-assistant.nix
> @@ -630,7 +627,13 @@ in
> [...]
>      ];
>  
> -    networking.firewall.allowedTCPPorts = mkIf cfg.openFirewall [ cfg.config.http.server_port ];
> +    networking.firewall.allowedTCPPorts = mkMerge [
> +      (mkIf cfg.openFirewall [ cfg.config.http.server_port ])
> +      (lib.mkIf cfg.openFirewallForComponents
> +        # https://www.home-assistant.io/integrations/sonos/#network-requirements
> +        (optional (useComponent "sonos") 1400)

```suggestion
        (optionals (useComponent "sonos") [ 1400 ])
```

`optional` can go to hell.
