From: "KellanStevens" <KellanStevens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] unifi-endpoint: init at 1.0.4-20; nixos/unifi-endpoint: init
Date: Fri, 09 Oct 2026 16:06:57 +0000
Message-ID: <566483.rc4232117353@nixpkgs.nixlore.dev>
In-Reply-To: <566483.rc4186271702@nixpkgs.nixlore.dev>
References: <566483@nixpkgs.nixlore.dev> <566483.rc4186271702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566483#discussion_r4232117353
X-GitHub-Login: KellanStevens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/unifi-endpoint.nix b/nixos/modules/programs/unifi-endpoint.nix
> @@ -0,0 +1,83 @@
> [...]
> +    # let the active local session do so without a password prompt.
> +    security.polkit.enable = true;
> +    security.polkit.enablePkexecWrapper = true;
> +    environment.etc."polkit-1/rules.d/50-unifi-endpoint.rules".source =
> +      "${cfg.package}/etc/polkit-1/rules.d/50-unifi-endpoint.rules";
> +
> +    # Upstream ships this so NetworkManager ignores the wg-quick tunnel.
> +    networking.networkmanager.unmanaged = [ "interface-name:ui-vpn" ];

I’d rather not assert it, because NetworkManager looks optional. Without nmcli the app logs nmcli not found in PATH; wifi operations will be no-ops and turns off wired 802.1X, but the VPN goes through wg-quick, and the helper falls back to resolvconf for DNS when NM isn’t there. So only the WiFi and wired-auth features need it. I’ve noted that in the option description instead. The unmanaged entry does nothing when NM is off, so it can stay unconditional.
