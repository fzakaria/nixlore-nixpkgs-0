From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/reaction: init
Date: Fri, 12 Dec 2025 17:54:59 +0000
Message-ID: <468019.rc2615104886@nixpkgs.nixlore.dev>
In-Reply-To: <468019.patch.10c4b77c91b5@nixpkgs.nixlore.dev>
References: <468019@nixpkgs.nixlore.dev> <468019.patch.10c4b77c91b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468019#discussion_r2615104886
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/reaction.nix b/nixos/tests/reaction.nix
> @@ -0,0 +1,96 @@
> [...]
> +      # Wait for everything to be ready.
> +      server.wait_for_unit("multi-user.target")
> +      server.wait_for_unit("reaction")
> +      server.wait_for_unit("sshd")
> +      client.wait_for_unit("multi-user.target")
> +
> +      client_addr = "${(lib.head nodes.client.networking.interfaces.eth1.ipv4.addresses).address}"
> +      server_addr = "${(lib.head nodes.server.networking.interfaces.eth1.ipv4.addresses).address}"

with ipv6 addresses, reaction is banning a `2001:db8:1::/64` cidr; so using ipv4 addresses instead

```
ssh:
  failedlogin:
    2001:db8:1::/64:
      actions:
        unban6:
        - 2025-12-14T17:51:43
```
