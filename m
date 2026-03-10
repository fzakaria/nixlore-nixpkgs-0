From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/rmfakecloud: add dataDir option
Date: Tue, 10 Mar 2026 07:28:27 +0000
Message-ID: <496769.rc2909874004@nixpkgs.nixlore.dev>
In-Reply-To: <496769.patch.8492111d057e@nixpkgs.nixlore.dev>
References: <496769@nixpkgs.nixlore.dev> <496769.patch.8492111d057e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496769#discussion_r2909874004
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/rmfakecloud.nix b/nixos/modules/services/misc/rmfakecloud.nix
> @@ -76,72 +88,88 @@ in
> [...]
> +
> +      tmpfiles.settings."10-rmfakecloud".${cfg.dataDir}.d = lib.mkIf isCustomDataDir {
> +        user = "root";
> +        group = "root";
> +        mode = "0700";
> +      };
> +
> +      mounts = lib.optional isCustomDataDir {

Could the directory be just set as `StateDirectory`? Or if you want a mount (e.g. leading path up to that directory not world-accessible) then would using systemd `serviceConfig.BindPaths` be more manageable?

I have a hard time managing global bind mounts, so I think these would be more appropriate (less surprising) to potential users... And either of these would allow working more easily with nixos systemd service "confinement" option too (I need to open a PR with that eventually... )
