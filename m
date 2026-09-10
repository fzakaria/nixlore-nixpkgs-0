From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lidarr: harden systemd
Date: Thu, 10 Sep 2026 21:12:06 +0000
Message-ID: <545384.rc3983537078@nixpkgs.nixlore.dev>
In-Reply-To: <545384.rc3881416533@nixpkgs.nixlore.dev>
References: <545384@nixpkgs.nixlore.dev> <545384.rc3881416533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545384#discussion_r3983537078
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

I'm not super interested in it as it feel a bit disconnected from the rest, while not using it makes it clear what is being enabled in the service unit.
