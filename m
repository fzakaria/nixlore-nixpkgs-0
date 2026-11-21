From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] odhcpd: init at 0-unstable-2026-11-08
Date: Sat, 21 Nov 2026 05:47:36 +0000
Message-ID: <586551.rc4650920061@nixpkgs.nixlore.dev>
In-Reply-To: <586551.rc4648168912@nixpkgs.nixlore.dev>
References: <586551@nixpkgs.nixlore.dev> <586551.rc4648168912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586551#discussion_r4650920061
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/odhcpd.nix b/nixos/modules/services/networking/odhcpd.nix
> @@ -0,0 +1,174 @@
> [...]
> +      })
> +    );
> +
> +    systemd.services.odhcpd = {
> +      description = "odhcpd DHCP, DHCPv6 and router advertisement server";
> +      wantedBy = [ "multi-user.target" ];
> +      after = [ "network.target" ] ++ devices;
> +      bindsTo = devices;

You're absolutely right. I'd built the service along the lines of a typical router, where the devices are static in practice. However, there could be electrical faults or so which would mean that odhcpd would simply go down if any interface it binds to disappears.

Fixed.

In addition, I've also added a small reload unit tied to each device coming up which would simply reload `odhcpd`, mirroring what happens in openwrt when a new device comes online. This is required because if a device does not exist when odhcpd comes up, then it ignores that device completely until the config is reloaded.
