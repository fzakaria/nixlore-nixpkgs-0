From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/traefik: add plugins option to install Nix-managed plugins
Date: Mon, 25 Aug 2025 15:56:45 +0000
Message-ID: <436793.rc2298489420@nixpkgs.nixlore.dev>
In-Reply-To: <436793.rc2298487562@nixpkgs.nixlore.dev>
References: <436793@nixpkgs.nixlore.dev> <436793.rc2298487562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436793#discussion_r2298489420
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
> +              ${getExe pkgs.coreutils "ln"} -s ${pluginsJoined} plugins-local

will this work if `plugins-local` does not exist already?
