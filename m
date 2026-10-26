From: "saschagrunert" <saschagrunert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] podman: 5.8.9 -> 6.1.4
Date: Mon, 26 Oct 2026 06:51:37 +0000
Message-ID: <566901.rc4374634585@nixpkgs.nixlore.dev>
In-Reply-To: <566901.patch.cd731290f728@nixpkgs.nixlore.dev>
References: <566901@nixpkgs.nixlore.dev> <566901.patch.cd731290f728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566901#discussion_r4374634585
X-GitHub-Login: saschagrunert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/podman/default.nix b/nixos/modules/virtualisation/podman/default.nix
> @@ -252,19 +239,14 @@ in
> [...]
> -            network_backend = "netavark";
> -            firewall_driver = lib.mkIf config.networking.nftables.enable "nftables";
> -          };
> +        interfaces.${network_interface} = {
> +          allowedUDPPorts = lib.mkIf dns_enabled [ 53 ];
> +          allowedTCPPorts = lib.mkIf dns_enabled [ 53 ];
>          };
>        };

This only covers the default network, and only when its `dns_enabled` is set. Networks created with `podman network create` have DNS enabled by default and get auto-named `podman1`, `podman2`, ..., so they need the rule regardless of that flag. Something like:

```suggestion
      networking.firewall = lib.mkIf (config.networking.firewall.backend != "firewalld") {
        interfaces = lib.genAttrs (
          lib.optional dns_enabled network_interface
          ++ lib.optional cfg.openDnsFirewall (
            if config.networking.firewall.backend == "nftables" then "podman*" else "podman+"
          )
        ) (_: {
          allowedUDPPorts = [ 53 ];
          allowedTCPPorts = [ 53 ];
        });
      };
```

plus a new option next to `defaultNetwork.settings`:

```nix
    openDnsFirewall = lib.mkOption {
      type = lib.types.bool;
      default = true;
      description = ''
        Whether to allow DNS (port 53) from all auto-named podman bridges (`podman1`, `podman2`, ...) to aardvark-dns.
        Networks with an explicitly set interface name are not covered.
      '';
    };
```

I checked that this evaluates with both backends and that the generated `iifname podman* ...` passes `nft -c`.
