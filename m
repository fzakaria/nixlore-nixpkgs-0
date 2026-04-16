From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/komodo-periphery: v2.0.0+ support
Date: Thu, 16 Apr 2026 23:00:39 +0000
Message-ID: <482922.rc3096863146@nixpkgs.nixlore.dev>
In-Reply-To: <482922.patch.ba380a05c9bb@nixpkgs.nixlore.dev>
References: <482922@nixpkgs.nixlore.dev> <482922.patch.ba380a05c9bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482922#discussion_r3096863146
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/komodo-periphery.nix b/nixos/tests/komodo-periphery.nix
> @@ -5,22 +5,123 @@
> [...]
> +    with subtest("v2 auth mode - startup"):
> +        v2auth.wait_for_unit("komodo-periphery.service")
> +        v2auth.wait_for_open_port(8121)
> +
> +    with subtest("v2 auth mode - environment variables"):
> +        v2auth.succeed("test -f /run/komodo-periphery/env")
> +        v2auth.succeed("grep -q 'PERIPHERY_PRIVATE_KEY' /run/komodo-periphery/env")
> +        v2auth.succeed("grep -q 'PERIPHERY_CORE_PUBLIC_KEYS' /run/komodo-periphery/env")

Also not a good test
