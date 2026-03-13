From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/network-interfaces: remove network-setup
Date: Fri, 13 Mar 2026 14:36:08 +0000
Message-ID: <481473.rc2931602639@nixpkgs.nixlore.dev>
In-Reply-To: <481473.patch.65c1c008f252@nixpkgs.nixlore.dev>
References: <481473@nixpkgs.nixlore.dev> <481473.patch.65c1c008f252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481473#discussion_r2931602639
X-GitHub-Login: flokli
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

I honestly don't understand what this code is doing.
It definitely needs a comment explaining why we're doing all this.

My guess, after looking into my🔮:
You do some parsing and bit shifting to determine if the gateway address is part of some subnet that's configured on the interface address itself?

That's not necessarily always the case. It's perfectly valid to just have `192.0.2.42/32` on your interface, and the gateway on the other side of the cable be at `198.51.100.1`, with only that IP. That's how networking with Hetzner dedicated servers looks like, for example.

In networkd, it would look like this:

```ini
[Match]
Name=en* eth*

[Network]
DHCP=no
Gateway=198.51.100.1

[Address]
Address=192.0.2.42
Peer=198.51.100.1
```

But I might have guessed wrong, and this is doing something else.

Can you explain what this is doing and why?
