From: "Patryk27" <Patryk27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] unifi-endpoint: init at 1.0.4-20; nixos/unifi-endpoint: init
Date: Mon, 05 Oct 2026 16:23:34 +0000
Message-ID: <566483.rc4186271702@nixpkgs.nixlore.dev>
In-Reply-To: <566483.patch.ba0bdf6f9cf0@nixpkgs.nixlore.dev>
References: <566483@nixpkgs.nixlore.dev> <566483.patch.ba0bdf6f9cf0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566483#discussion_r4186271702
X-GitHub-Login: Patryk27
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

It seems that unifi-endpoint requires network-manager, right? If so, we should add an assertion that `networking.networkmanager.enable` is on.
