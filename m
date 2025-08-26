From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/traefik: refactor, add `plugins` option, add documentation
Date: Tue, 26 Aug 2025 12:27:45 +0000
Message-ID: <437073.rc2300835719@nixpkgs.nixlore.dev>
In-Reply-To: <437073.rc2300820594@nixpkgs.nixlore.dev>
References: <437073@nixpkgs.nixlore.dev> <437073.rc2300820594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437073#discussion_r2300835719
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/traefik.nix b/nixos/modules/services/web-servers/traefik.nix
> @@ -130,12 +143,25 @@ in
> [...]
> +              pluginsJoined = pkgs.symlinkJoin {
> +                name = "traefik-plugins";
> +                paths = cfg.plugins;
> +              };
> +            in
> +            pkgs.writeShellScript "traefik-pre-start-plugins" ''
> +              umask 077
> +              ${getExe' pkgs.coreutils "ln"} -s ${pluginsJoined} plugins-local

`${getExe' pkgs.coreutils "ln"} -Tfs ${pluginsJoined} ${workDir}/plugins-local`
is my current iteration
