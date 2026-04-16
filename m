From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/komodo-periphery: v2.0.0+ support
Date: Thu, 16 Apr 2026 22:59:46 +0000
Message-ID: <482922.rc3096859926@nixpkgs.nixlore.dev>
In-Reply-To: <482922.patch.ba380a05c9bb@nixpkgs.nixlore.dev>
References: <482922@nixpkgs.nixlore.dev> <482922.patch.ba380a05c9bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482922#discussion_r3096859926
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/komodo-periphery.nix b/nixos/tests/komodo-periphery.nix
> @@ -5,22 +5,123 @@
> [...]
> -    machine.succeed("systemctl status komodo-periphery.service")
> +    start_all()
> +
> +    # === Test 1: Legacy mode (v1 passkeys) ===
> +    with subtest("Legacy mode - basic startup"):
> +        legacy.wait_for_unit("komodo-periphery.service")
> +        legacy.wait_for_open_port(8120)
> +        legacy.succeed("systemctl status komodo-periphery.service")

```suggestion
        legacy.wait_for_unit("komodo-periphery.service")
        legacy.wait_for_open_port(8120)
```
