From: "undefined-landmark" <undefined-landmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qbittorrent: add password file option to webui
Date: Mon, 23 Mar 2026 15:47:15 +0000
Message-ID: <501463.rc2975910370@nixpkgs.nixlore.dev>
In-Reply-To: <501463.patch.be20a428b830@nixpkgs.nixlore.dev>
References: <501463@nixpkgs.nixlore.dev> <501463.patch.be20a428b830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501463#discussion_r2975910370
X-GitHub-Login: undefined-landmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/qbittorrent.nix b/nixos/modules/services/torrent/qbittorrent.nix
> @@ -154,11 +193,15 @@ in
> [...]
> -          "${cfg.profileDir}/qBittorrent/config/qBittorrent.conf"."C+" = mkIf (cfg.serverConfig != { }) {
> -            mode = "600";
> -            inherit (cfg) user group;
> -            argument = toString configFile;
> -          };
> +          # if using the webuiPasswordFile then let that script create the
> +          # config file to inject the hashed password
> +          "${cfg.profileDir}/qBittorrent/config/qBittorrent.conf"."C+" =

`configPath` can be used here
