From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Frigate/multiprocessing socket fix
Date: Wed, 26 Aug 2026 21:19:46 +0000
Message-ID: <555428.rc3866816124@nixpkgs.nixlore.dev>
In-Reply-To: <555428.patch.4093442be1fe@nixpkgs.nixlore.dev>
References: <555428@nixpkgs.nixlore.dev> <555428.patch.4093442be1fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555428#discussion_r3866816124
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/video/frigate.nix b/nixos/modules/services/video/frigate.nix
> @@ -802,5 +802,12 @@ in
> [...]
>      };
> +    systemd.tmpfiles.settings = {
> +      "frigate" = {
> +        "/tmp/systemd-private-%b-${config.systemd.services.frigate.name}-*/tmp/pymp-*" = {
> +          x = { };
> +        };
> +      };
> +    };

```suggestion

    systemd.tmpfiles.settings."frigate" = {
        # prevent gc of multiprocessing forkserver socket due to default systemd tmpfiles rules
        "/tmp/systemd-private-%b-${config.systemd.services.frigate.name}-*/tmp/pymp-*".x = { };
    };
```

the added spacing is intentional
