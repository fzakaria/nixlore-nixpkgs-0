From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/komodo-periphery: v2.0.0+ support
Date: Sun, 28 Jun 2026 17:53:24 +0000
Message-ID: <482922.rc3488301238@nixpkgs.nixlore.dev>
In-Reply-To: <482922.patch.ba380a05c9bb@nixpkgs.nixlore.dev>
References: <482922@nixpkgs.nixlore.dev> <482922.patch.ba380a05c9bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482922#discussion_r3488301238
X-GitHub-Login: SuperSandro2000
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

Can we test something functional instead of dirs being created?
