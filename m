From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/traefik: refactor
Date: Thu, 22 Jan 2026 02:37:58 +0000
Message-ID: <482512.rc2715087814@nixpkgs.nixlore.dev>
In-Reply-To: <482512.patch.ee9fdd67b9cb@nixpkgs.nixlore.dev>
References: <482512@nixpkgs.nixlore.dev> <482512.patch.ee9fdd67b9cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482512#discussion_r2715087814
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/traefik.nix b/nixos/modules/services/web-servers/traefik.nix
> @@ -5,164 +5,430 @@
> [...]
>          NoNewPrivileges = true;
> -        LimitNPROC = 64;
> +        TasksMax = 64;
>          LimitNOFILE = 1048576;
>          PrivateTmp = true;
>          PrivateDevices = true;
>          ProtectHome = true;
>          ProtectSystem = "full";

This is set to `strict` upstream; I don't know the full implications (either way) of this off the top of my head
https://github.com/traefik/traefik/blob/94eba471f19034627e94bdea3e2dd79d24de1af1/contrib/systemd/traefik.service#L21C16-L21C22
