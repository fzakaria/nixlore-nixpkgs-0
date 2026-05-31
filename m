From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] {nixos, nixos/tests}/traefik: re-refactor traefik, update tests
Date: Sun, 31 May 2026 20:53:01 +0000
Message-ID: <490985.rc3330916950@nixpkgs.nixlore.dev>
In-Reply-To: <490985.rc2859207956@nixpkgs.nixlore.dev>
References: <490985@nixpkgs.nixlore.dev> <490985.rc2859207956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490985#discussion_r3330916950
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/traefik.nix b/nixos/modules/services/web-servers/traefik.nix
> @@ -1,168 +1,540 @@
> [...]
> -        ProtectSystem = "full";
> +        ProtectSystem = "strict";
> +        ProtectKernelTunables = true;
> +        ProtectControlGroups = true;
>          ReadWritePaths = [ cfg.dataDir ];
> +        ReadOnlyPaths = optional (cfg.dynamic.dir != null) cfg.dynamic.dir;
> +        RuntimeDirectoryMode = "0700";
>          RuntimeDirectory = "traefik";

That just means `/run/traefik`, yes
