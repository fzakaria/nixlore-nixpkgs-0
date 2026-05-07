From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/home-assistant: open sonos component specific ports when in use and openFirewall is true
Date: Thu, 07 May 2026 16:57:59 +0000
Message-ID: <497705.rc3203246768@nixpkgs.nixlore.dev>
In-Reply-To: <497705.patch.02080bb9b191@nixpkgs.nixlore.dev>
References: <497705@nixpkgs.nixlore.dev> <497705.patch.02080bb9b191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497705#discussion_r3203246768
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/home-assistant.nix b/nixos/modules/services/home-automation/home-assistant.nix
> @@ -566,20 +567,16 @@ in
> [...]
> -      type = types.package;
> -      description = ''
> -        The final Home Assistant package which is being used in the service.
> -      '';
> +    openFirewall = mkOption {
> +      default = false;
> +      type = types.bool;
> +      description = "Whether to open the firewall for the specified frontend port. For components specific ports see openFirewallForComponents.";

```suggestion
      description = ''
      	Whether to open the firewall for the specified frontend port

		:::{.note}	
      	For components specific ports see {option}`services.home-assistant.openFirewallForComponents`.
      	:::
     '';
```
