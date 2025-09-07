From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/network-interfaces: IP types for interfaces, gateways, and routes
Date: Sun, 07 Sep 2025 16:08:48 +0000
Message-ID: <440943.rc2328745526@nixpkgs.nixlore.dev>
In-Reply-To: <440943.patch.d3e5f5a8d9c7@nixpkgs.nixlore.dev>
References: <440943@nixpkgs.nixlore.dev> <440943.patch.d3e5f5a8d9c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440943#discussion_r2328745526
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-interfaces.nix b/nixos/modules/tasks/network-interfaces.nix
> @@ -68,13 +68,18 @@ let
>    # We must escape interfaces due to the systemd interpretation
>    subsystemDevice = interface: "sys-subsystem-net-devices-${escapeSystemdPath interface}.device";
>  
> +  addrTypeDynamic =
> +    v:
> +    assert v == 4 || v == 6;
> +    if v == 4 then lib.types.address.ipv4 else lib.types.address.ipv6;

Might be better to do this:
```suggestion
  addrTypeDynamic =
    v:
    if v == 4 then lib.types.address.ipv4 else if v == 6 then lib.types.address.ipv6 else lib.throw "...";
```
