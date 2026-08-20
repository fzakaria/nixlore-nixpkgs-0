From: "karlbeecken" <karlbeecken@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/esphome: convert to new device builder
Date: Thu, 20 Aug 2026 19:34:13 +0000
Message-ID: <550245.rc3824736460@nixpkgs.nixlore.dev>
In-Reply-To: <550245.patch.b318cffd3b33@nixpkgs.nixlore.dev>
References: <550245@nixpkgs.nixlore.dev> <550245.patch.b318cffd3b33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550245#discussion_r3824736460
X-GitHub-Login: karlbeecken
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

`!cfg.enableUnixSocket` is not correct anymore as the remoteBuildPort is still used when using a UNIX socket. So it should be open regardless, only the normal port can be conditional
