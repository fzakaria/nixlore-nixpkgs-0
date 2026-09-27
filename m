From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/esphome: convert to new device builder
Date: Sun, 27 Sep 2026 18:50:20 +0000
Message-ID: <550245.rc4116512813@nixpkgs.nixlore.dev>
In-Reply-To: <550245.rc3824736460@nixpkgs.nixlore.dev>
References: <550245@nixpkgs.nixlore.dev> <550245.rc3824736460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550245#discussion_r4116512813
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/esphome.nix b/nixos/modules/services/home-automation/esphome.nix
> @@ -100,10 +145,27 @@ in
> [...]
> +    (mkRemovedOptionModule [ "services" "esphome" "usePing" ] ''
> +      This option is no longer used by the ESPHome Device Builder which replaced the legacy ESPHome dashboard.
> +    '')
> +  ];
> +
>    config = mkIf cfg.enable {
> -    networking.firewall.allowedTCPPorts = mkIf (cfg.openFirewall && !cfg.enableUnixSocket) [ cfg.port ];
> +    networking.firewall.allowedTCPPorts = mkIf (cfg.openFirewall && !cfg.enableUnixSocket) [

I've changed the logic, it will now always open the `remoteBuildPort` when `openFirewall` is set and only add the web port when `enableUnixSocket` is not set. I think this should be correct, but if someone could take a second look that might be helpful just to make sure.
