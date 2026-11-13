From: "haylinmoore" <haylinmoore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] odhcpd: init at 0-unstable-2026-11-08
Date: Fri, 13 Nov 2026 19:01:29 +0000
Message-ID: <586551.rc4567415363@nixpkgs.nixlore.dev>
In-Reply-To: <586551.patch.71926f50fd5c@nixpkgs.nixlore.dev>
References: <586551@nixpkgs.nixlore.dev> <586551.patch.71926f50fd5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586551#discussion_r4567415363
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/odhcpd.nix b/nixos/modules/services/networking/odhcpd.nix
> @@ -0,0 +1,158 @@
> [...]
> +      '';
> +    };
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    services.odhcpd.settings.odhcpd.odhcpd.piodir = lib.mkDefault "/var/lib/odhcpd";
> +
> +    networking.firewall.allowedUDPPorts = lib.mkIf cfg.openFirewall [

Hm shouldn't this be interface scoped? I imagine we want to enable DHCP on upstream facing interfaces
