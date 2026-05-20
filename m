From: "humemm" <humemm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/network-interfaces: remove network-setup [v2]
Date: Wed, 20 May 2026 18:44:45 +0000
Message-ID: <515773.c4501563586@nixpkgs.nixlore.dev>
In-Reply-To: <515773@nixpkgs.nixlore.dev>
References: <515773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515773#issuecomment-4501563586
X-GitHub-Login: humemm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rnhmjoj 

This PR introduces a breaking change for NixOS containers that use `localAddress` without explicit `networking.interfaces` configuration.

## Issue

When `networking.defaultGateway` is set, containers lose their default route after this change. Root cause: the new `isGateway` function only considers interfaces declared in `config.networking.interfaces`, but containers using `localAddress` get their IP assigned by systemd-nspawn, not by NixOS networking config.

Since the interface isn't in the `interfaces` list, `gateway4Iface` is empty and `ip route add default` never runs.

## Repro

```nix
# Container config
{
  "container-name" = {
    localAddress = "192.168.0.12/24";
    config.networking = {
      defaultGateway = "192.168.0.1";
    };
  };
};
```

Boot container → `ip route` shows only the connected subnet, no default route. Traffic to external networks fails with `network unreachable`.

## Workaround

Two changes required in each container config:

```nix
networking = {
  interfaces.eth0 = {};  # Register eth0 in NixOS networking module
  defaultGateway = {
    address = "192.168.0.1";
    interface = "eth0";   # Tell isGateway which interface owns the gateway
  };
};
```

This works because `isGateway` matches `iface.name == gateway.interface`, then the per-interface service configures the default route.

## Suggestion

**Don't introduce this breaking change.** The `isGateway` function should detect the container case (e.g., check for `boot.isContainer` or inspect live interfaces via `/run/systemd/netif` or `networkctl`) and fall back to the old behavior. Alternatively, throw a clear error message when `defaultGateway` is set but `interfaces` is empty, so users know what to fix.
