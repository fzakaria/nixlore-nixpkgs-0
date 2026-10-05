From: "aaravrav" <aaravrav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/docker-rootless: add option to autoprune on schedule
Date: Mon, 05 Oct 2026 17:18:19 +0000
Message-ID: <445757.rc4186758325@nixpkgs.nixlore.dev>
In-Reply-To: <445757.patch.a9bc073dc592@nixpkgs.nixlore.dev>
References: <445757@nixpkgs.nixlore.dev> <445757.patch.a9bc073dc592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445757#discussion_r4186758325
X-GitHub-Login: aaravrav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/docker-rootless.nix b/nixos/modules/virtualisation/docker-rootless.nix
> @@ -101,6 +161,37 @@ in
>          StartLimitBurst = 3;
>        };
>      };
> +
> +    systemd.user.services.docker-prune = {
> +      description = "Prune docker resources";
> +

```suggestion
environment.DOCKER_HOST = "unix://%t/docker.sock";
```

By default the service is connecting to `/var/run/docker.sock` because nowhere it is specified to use the rootless socket
