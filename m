From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/home-assistant: open sonos component specific ports when in use and openFirewall is true
Date: Thu, 07 May 2026 17:28:40 +0000
Message-ID: <497705.rc3203455267@nixpkgs.nixlore.dev>
In-Reply-To: <497705.patch.02080bb9b191@nixpkgs.nixlore.dev>
References: <497705@nixpkgs.nixlore.dev> <497705.patch.02080bb9b191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497705#discussion_r3203455267
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/home-assistant.nix b/nixos/modules/services/home-automation/home-assistant.nix
> @@ -566,20 +567,16 @@ in
> [...]
>      };
>  
> -    openFirewall = mkOption {
> +    openFirewallForComponents = mkOption {
>        default = false;
>        type = types.bool;
> -      description = "Whether to open the firewall for the specified port.";
> +      description = "Whether to open required firewall ports for enabled components. For the frontend see openFirewall.";

```suggestion
      description = ''
      	Whether to open required firewall ports for enabled components.
      	
      	:::{.note}
      	For the frontend see {option}`services.home-assistant.openFirewall`.
      	:::
      '';
```
