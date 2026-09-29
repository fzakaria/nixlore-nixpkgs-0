From: "KellanStevens" <KellanStevens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] unifi-endpoint: init at 1.0.4-20; nixos/unifi-endpoint: init
Date: Tue, 29 Sep 2026 19:09:21 +0000
Message-ID: <566483.rc4137301792@nixpkgs.nixlore.dev>
In-Reply-To: <566483.rc4111110164@nixpkgs.nixlore.dev>
References: <566483@nixpkgs.nixlore.dev> <566483.rc4111110164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566483#discussion_r4137301792
X-GitHub-Login: KellanStevens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/unifi-endpoint.nix b/nixos/modules/programs/unifi-endpoint.nix
> @@ -0,0 +1,74 @@
> [...]
> +    # Upstream rules: let the active local session start the VPN helper
> +    # without a password prompt.
> +    security.polkit.enable = true;
> +    environment.etc."polkit-1/rules.d/50-unifi-endpoint.rules".source =
> +      "${cfg.package}/etc/polkit-1/rules.d/50-unifi-endpoint.rules";
> +
> +    # The helper brings the tunnel up with wg-quick; keep NetworkManager off it.
> +    networking.networkmanager.unmanaged = [ "interface-name:ui-vpn" ];

I haven't tested without it. Upstream's .deb ships the same setting so NetworkManager leaves the ui-vpn tunnel alone. Happy to test without it if you'd like to drop it.
