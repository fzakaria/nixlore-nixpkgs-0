From: "artemist" <artemist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nix: Add support for running an unprivileged daemon
Date: Thu, 19 Feb 2026 14:48:20 +0000
Message-ID: <491809.rc2828318873@nixpkgs.nixlore.dev>
In-Reply-To: <491809.patch.bd49e43206e9@nixpkgs.nixlore.dev>
References: <491809@nixpkgs.nixlore.dev> <491809.patch.bd49e43206e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491809#discussion_r2828318873
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/nix-daemon.nix b/nixos/modules/services/system/nix-daemon.nix
> @@ -62,6 +62,93 @@ in
> [...]
> +              count = cfg.settings.id-count;
> +            }
> +          ];
> +        };
> +
> +        systemd.tmpfiles.rules = [
> +          "d /nix/store                 0755 ${config.nix.daemonUser} ${config.nix.daemonGroup} - -"
> +          "Z /nix/var                   0755 ${config.nix.daemonUser} ${config.nix.daemonGroup} - -"

This is the part i'm least happy about, but there are a number of files that need to be owned by the daemon user and it's easier to use a recursive change ownership than listing the directories manually.
