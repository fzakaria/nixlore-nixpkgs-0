From: "ChanningHe" <ChanningHe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/komodo-periphery: v2.0.0+ support
Date: Mon, 29 Jun 2026 03:31:02 +0000
Message-ID: <482922.rc3489155511@nixpkgs.nixlore.dev>
In-Reply-To: <482922.rc3488301238@nixpkgs.nixlore.dev>
References: <482922@nixpkgs.nixlore.dev> <482922.rc3488301238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482922#discussion_r3489155511
X-GitHub-Login: ChanningHe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/komodo-periphery.nix b/nixos/tests/komodo-periphery.nix
> @@ -5,22 +5,46 @@
> [...]
> -    machine.succeed("systemctl status komodo-periphery.service")
> +    start_all()
> +
> +    with subtest("Periphery starts with inbound and outbound configured"):
> +        periphery.wait_for_unit("komodo-periphery.service")
> +        periphery.wait_for_open_port(8120)
> +
> +    with subtest("Periphery creates managed directories"):

Thanks for the review! Added a `/version` curl on the inbound node, and a basic `systemctl is-active` check to make sure it doesn't crash on the onbound node.
