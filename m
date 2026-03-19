From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/home-assistant: open sonos component specific ports when in use and openFirewall is true
Date: Thu, 19 Mar 2026 01:27:06 +0000
Message-ID: <497705.rc2957184147@nixpkgs.nixlore.dev>
In-Reply-To: <497705.patch.02080bb9b191@nixpkgs.nixlore.dev>
References: <497705@nixpkgs.nixlore.dev> <497705.patch.02080bb9b191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497705#discussion_r2957184147
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/home-assistant.nix b/nixos/modules/services/home-automation/home-assistant.nix
> @@ -620,7 +620,15 @@ in
> [...]
> +    networking.firewall.allowedTCPPorts = mkIf cfg.openFirewall (
> +      [ cfg.config.http.server_port ]
> +      ++
> +        # https://www.home-assistant.io/integrations/sonos/#network-requirements
> +        optionals (elem useComponent "sonos") [
> +          1400
> +          1443
> +        ]

```suggestion
        optionals (elem useComponent "sonos") [
          1400
        ]
```

> Playing audio using the announce option or TTS requires TCP port 1443 on each Sonos device to be reachable **from the Home Assistant host**.
