From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/home-assistant: open sonos component specific ports when in use and openFirewall is true
Date: Thu, 19 Mar 2026 23:02:23 +0000
Message-ID: <497705.rc2963167608@nixpkgs.nixlore.dev>
In-Reply-To: <497705.patch.02080bb9b191@nixpkgs.nixlore.dev>
References: <497705@nixpkgs.nixlore.dev> <497705.patch.02080bb9b191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497705#discussion_r2963167608
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/home-assistant.nix b/nixos/modules/services/home-automation/home-assistant.nix
> @@ -620,7 +620,14 @@ in
> [...]
>      ];
>  
> -    networking.firewall.allowedTCPPorts = mkIf cfg.openFirewall [ cfg.config.http.server_port ];
> +    networking.firewall.allowedTCPPorts = mkIf cfg.openFirewall (
> +      [ cfg.config.http.server_port ]
> +      ++
> +        # https://www.home-assistant.io/integrations/sonos/#network-requirements
> +        optionals (elem useComponent "sonos") [

I don't understand this expression.

`elem` tests list membership, but `useComponent` consumes a component and returns a bool whet her it is used.


```suggestion
        optionals (useComponent "sonos") [
```
