From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/network-interfaces: remove network-setup
Date: Fri, 13 Mar 2026 14:57:54 +0000
Message-ID: <481473.rc2931759415@nixpkgs.nixlore.dev>
In-Reply-To: <481473.rc2931602639@nixpkgs.nixlore.dev>
References: <481473@nixpkgs.nixlore.dev> <481473.rc2931602639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481473#discussion_r2931759415
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-interfaces-scripted.nix b/nixos/modules/tasks/network-interfaces-scripted.nix
> @@ -51,6 +51,55 @@ let
> [...]
> +    let
> +      prefix = lib.take net.prefixLength (parseAddr.${v} net.address);
> +      match = lib.zipListsWith (a: b: a == b) prefix (parseAddr.${v} addr);
> +    in
> +    lib.all lib.id match;
> +
> +  # Checks if the interface `iface` is that of the `gateway`
> +  isGateway =

Check the commit message if you missed it. The main idea here is to move the configuration of the default gateway from `network-setup.service` to `network-addresses-<iface>.service`, where `<iface>` is the interface used to reach the gateway.

> You do some parsing and bit shifting to determine if the gateway address is part of some subnet that's configured on the interface address itself?

Correct. This is needed if the interface is not explicitely set with `networking.defaultGateway.interface`.

> That's not necessarily always the case. It's perfectly valid to just have 192.0.2.42/32 on your interface, and the gateway on the other side of the cable be at 198.51.100.1

Ok, and in this case you have to specify the default interface, right? Otherwise how will the kernel know how to reach 198.51.100.1?
