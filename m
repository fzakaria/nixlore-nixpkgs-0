From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/traefik: refactor
Date: Thu, 22 Jan 2026 20:31:01 +0000
Message-ID: <482512.rc2718528619@nixpkgs.nixlore.dev>
In-Reply-To: <482512.rc2715087814@nixpkgs.nixlore.dev>
References: <482512@nixpkgs.nixlore.dev> <482512.rc2715087814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482512#discussion_r2718528619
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

I think it's safe to set `ProtectSystem = "strict";`, which is more restrictive than `full`. The main difference it seems to make is what paths are writable; Traefik already has good control on state files and the `dataDir` option is already added to `ReadWritePaths`.
