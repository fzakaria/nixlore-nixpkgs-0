From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/traefik: refactor, add `plugins` option, add documentation
Date: Sat, 13 Sep 2025 03:35:07 +0000
Message-ID: <437073.rc2345831548@nixpkgs.nixlore.dev>
In-Reply-To: <437073.rc2300820594@nixpkgs.nixlore.dev>
References: <437073@nixpkgs.nixlore.dev> <437073.rc2300820594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437073#discussion_r2345831548
X-GitHub-Login: SigmaSquadron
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

systemd tmpfiles should work for this. Added a `L+` rule.
