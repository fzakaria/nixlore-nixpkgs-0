From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/network-interfaces: IP types for interfaces, gateways, and routes
Date: Sun, 07 Sep 2025 23:08:15 +0000
Message-ID: <440943.rc2328883125@nixpkgs.nixlore.dev>
In-Reply-To: <440943.patch.d3e5f5a8d9c7@nixpkgs.nixlore.dev>
References: <440943@nixpkgs.nixlore.dev> <440943.patch.d3e5f5a8d9c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440943#discussion_r2328883125
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-interfaces.nix b/nixos/modules/tasks/network-interfaces.nix
> @@ -68,13 +68,23 @@ let
>    # We must escape interfaces due to the systemd interpretation
>    subsystemDevice = interface: "sys-subsystem-net-devices-${escapeSystemdPath interface}.device";
>  
> +  addrTypeDynamic =
> +    v:
> +    assert v == 4 || v == 6;

This assert was left over from before, but after realizing that this is a private API, just revert what I said about the if/else — the assert is fine. Sorry!
