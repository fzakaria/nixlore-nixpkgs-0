From: "kmein" <kmein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] nixos/test-driver: add support for nspawn containers
Date: Tue, 10 Mar 2026 15:15:59 +0000
Message-ID: <478109.rc2912511147@nixpkgs.nixlore.dev>
In-Reply-To: <478109.rc2903910770@nixpkgs.nixlore.dev>
References: <478109@nixpkgs.nixlore.dev> <478109.rc2903910770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478109#discussion_r2912511147
X-GitHub-Login: kmein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing/network.nix b/nixos/lib/testing/network.nix
> @@ -64,29 +64,42 @@ let
> [...]
> +              hostnames =
> +                optionalString (
> +                  remoteConfig.networking.domain != null
> +                ) "${remoteConfig.networking.hostName}.${remoteConfig.networking.domain} "
> +                + "${remoteConfig.networking.hostName}\n";
> +            in
> +            builtins.concatStringsSep "" (map (ip: "${ip} ${hostnames}") sharedIps)
> +          ) testModuleArgs.config.allMachines;

I ran all tests that use multiple VLANS

```console
$ nix shell nixpkgs#pcre --command pcregrep -lrM "virtualisation\.vlans\s*=\s*\[([^\]]*?\d){2,}" nixos/tests
nixos/tests/tayga.nix
nixos/tests/systemd-networkd-vrf.nix
nixos/tests/networking/router.nix
nixos/tests/networking/networkd-and-scripted.nix
nixos/tests/tinc/default.nix
nixos/tests/initrd-network-openvpn/default.nix
nixos/tests/bittorrent.nix
nixos/tests/openssh.nix
nixos/tests/libreswan-nat.nix
nixos/tests/nat.nix
nixos/tests/jool.nix
nixos/tests/wireguard/dynamic-refresh.nix
nixos/tests/strongswan-swanctl.nix
nixos/tests/upnp.nix
nixos/tests/libreswan.nix
nixos/tests/clatd.nix
nixos/tests/systemd-networkd-ipv6-prefix-delegation.nix
nixos/tests/squid.nix
nixos/tests/easytier.nix
nixos/tests/babeld.nix
nixos/tests/frr.nix
nixos/tests/iscsi-multipath-root.nix
nixos/tests/nixos-test-driver/containers.nix
nixos/tests/firezone/firezone.nix
nixos/tests/dublin-traceroute.nix
nixos/tests/test-containers-bittorrent.nix
```

The ones that were broken by my fix were: `systemd-networkd-vrf`, `strongswan-swanctl`, `dublin-traceroute`, `frr`, `jool`.
My commit removed machines from `/etc/hosts` if there wasn't a VLAN in common with them. This caused some of these tests to fail, because even though the routing protocol in question, e.g. FRR, established a connection between the two VLANs, they did not know the machines on the other network.

I committed a workaround that re-adds each machine's primary IPv{4,6} address to each machine's `/etc/hosts`.
