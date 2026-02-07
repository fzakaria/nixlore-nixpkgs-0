From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/adguardhome: harden systemd service
Date: Sat, 07 Feb 2026 16:01:06 +0000
Message-ID: <487773.rc2777720572@nixpkgs.nixlore.dev>
In-Reply-To: <487773.patch.c9711424f80d@nixpkgs.nixlore.dev>
References: <487773@nixpkgs.nixlore.dev> <487773.patch.c9711424f80d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487773#discussion_r2777720572
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/adguardhome.nix b/nixos/modules/services/networking/adguardhome.nix
> @@ -196,11 +196,41 @@ in
> [...]
> +        ProtectKernelTunables = true;
> +        ProtectSystem = "strict";
> +        RemoveIPC = true;
> +        RestrictAddressFamilies = [
> +          "AF_NETLINK"
> +          "AF_INET"
> +          "AF_INET6"
> +        ];

```suggestion
        RestrictAddressFamilies = [
          "AF_NETLINK"
          "AF_INET"
          "AF_INET6"
        ]
        ++ lib.optionals cfg.allowDHCP [ "AF_PACKET" ];
```

this should fix the nixos test failure (`nixosTests.adguardhome`)
