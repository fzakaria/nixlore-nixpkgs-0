From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/komodo-periphery: v2.0.0+ support
Date: Thu, 16 Apr 2026 23:00:12 +0000
Message-ID: <482922.rc3096861461@nixpkgs.nixlore.dev>
In-Reply-To: <482922.patch.ba380a05c9bb@nixpkgs.nixlore.dev>
References: <482922@nixpkgs.nixlore.dev> <482922.patch.ba380a05c9bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482922#discussion_r3096861461
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/komodo-periphery.nix b/nixos/tests/komodo-periphery.nix
> @@ -5,22 +5,123 @@
> [...]
> +
> +    with subtest("Legacy mode - user and permissions"):
> +        legacy.succeed("id komodo-periphery")
> +        legacy.succeed("stat -c '%U' /var/lib/komodo-periphery | grep -q komodo-periphery")
> +
> +    with subtest("Legacy mode - environment file with passkeys"):
> +        legacy.succeed("test -f /run/komodo-periphery/env")
> +        legacy.succeed("grep -q 'PERIPHERY_PASSKEYS' /run/komodo-periphery/env")

That is also rather pointless to test. We should test if auth works.
