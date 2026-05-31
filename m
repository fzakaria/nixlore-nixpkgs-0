From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scanservjs: package the backend with the frontend
Date: Sun, 31 May 2026 14:29:15 +0000
Message-ID: <492318.rc3330359999@nixpkgs.nixlore.dev>
In-Reply-To: <492318.rc3300026307@nixpkgs.nixlore.dev>
References: <492318@nixpkgs.nixlore.dev> <492318.rc3300026307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492318#discussion_r3330359999
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/scanservjs.nix b/nixos/modules/services/hardware/scanservjs.nix
> @@ -143,7 +143,11 @@ in
> [...]
>        };
>        serviceConfig = {
> -        ExecStart = lib.getExe package;
> +        ExecStart = lib.getExe cfg.package;
> +        ExecStartPre = [
> +          "${lib.getExe' pkgs.coreutils "mkdir"} -p ${cfg.stateDir}/data/preview"
> +          "${lib.getExe' pkgs.coreutils "ln"} -sf ${cfg.package}/lib/data/preview/default.jpg ${cfg.stateDir}/data/preview/default.jpg"
> +        ];

Changed
