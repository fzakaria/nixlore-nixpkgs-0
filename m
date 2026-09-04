From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lidarr: harden systemd
Date: Fri, 04 Sep 2026 19:43:18 +0000
Message-ID: <545384.rc3937396231@nixpkgs.nixlore.dev>
In-Reply-To: <545384.rc3881416533@nixpkgs.nixlore.dev>
References: <545384@nixpkgs.nixlore.dev> <545384.rc3881416533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545384#discussion_r3937396231
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/servarr/lidarr.nix b/nixos/modules/services/misc/servarr/lidarr.nix
> @@ -70,6 +113,74 @@ in
>          EnvironmentFile = cfg.environmentFiles;
>          ExecStart = "${cfg.package}/bin/Lidarr -nobrowser -data='${cfg.dataDir}'";
>          Restart = "on-failure";
> +
> +        # Hardening
> +        RuntimeDirectory = "lidarr";
> +        RootDirectory = "/run/lidarr"; # pivot_root to /run/lidarr

Interesting, I've not heard of that before. I'll try it out.
