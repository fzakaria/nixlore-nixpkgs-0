From: "Patryk27" <Patryk27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] unifi-endpoint: init at 1.0.4-20; nixos/unifi-endpoint: init
Date: Sat, 26 Sep 2026 10:51:02 +0000
Message-ID: <566483.rc4111143056@nixpkgs.nixlore.dev>
In-Reply-To: <566483.patch.ba0bdf6f9cf0@nixpkgs.nixlore.dev>
References: <566483@nixpkgs.nixlore.dev> <566483.patch.ba0bdf6f9cf0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566483#discussion_r4111143056
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/unifi-endpoint.nix b/nixos/modules/programs/unifi-endpoint.nix
> @@ -0,0 +1,74 @@
> [...]
> +    security.polkit.enable = true;
> +    environment.etc."polkit-1/rules.d/50-unifi-endpoint.rules".source =
> +      "${cfg.package}/etc/polkit-1/rules.d/50-unifi-endpoint.rules";
> +
> +    # The helper brings the tunnel up with wg-quick; keep NetworkManager off it.
> +    networking.networkmanager.unmanaged = [ "interface-name:ui-vpn" ];
> +
> +    # Membership gates installing workspace CA certificates.

```nix
# Only people in this group can install workspace CA certificates.
```
We could mention this nearby `mkEnableOption` as well, as in:
```
UniFi Endpoint, Ubiquiti's UniFi Identity VPN and WiFi client.

Note that if you want to install workspace CA certificates,
you'll have to add your user to the `unifi-endpoint` group:

'''nix (ofc. using backticks)
users.users.alice.extraGroups = [ "unifi-endpoint" ];
'''
```
