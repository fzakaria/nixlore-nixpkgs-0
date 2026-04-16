From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/komodo-periphery: v2.0.0+ support
Date: Thu, 16 Apr 2026 23:00:04 +0000
Message-ID: <482922.rc3096860857@nixpkgs.nixlore.dev>
In-Reply-To: <482922.patch.ba380a05c9bb@nixpkgs.nixlore.dev>
References: <482922@nixpkgs.nixlore.dev> <482922.patch.ba380a05c9bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482922#discussion_r3096860857
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/komodo-periphery.nix b/nixos/tests/komodo-periphery.nix
> @@ -5,22 +5,123 @@
> [...]
> +        legacy.succeed("test -d /var/lib/komodo-periphery/stacks")
> +        legacy.succeed("test -d /var/lib/komodo-periphery/builds")
> +        legacy.succeed("test -d /var/lib/komodo-periphery/keys")
> +        legacy.succeed("test -d /var/lib/komodo-periphery/ssl")
> +
> +    with subtest("Legacy mode - user and permissions"):
> +        legacy.succeed("id komodo-periphery")
> +        legacy.succeed("stat -c '%U' /var/lib/komodo-periphery | grep -q komodo-periphery")

```suggestion
```
We are not testing the module with that
