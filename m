From: "undefined-landmark" <undefined-landmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qbittorrent: add password file option to webui
Date: Wed, 25 Mar 2026 13:30:03 +0000
Message-ID: <501463.rc2988240778@nixpkgs.nixlore.dev>
In-Reply-To: <501463.patch.be20a428b830@nixpkgs.nixlore.dev>
References: <501463@nixpkgs.nixlore.dev> <501463.patch.be20a428b830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501463#discussion_r2988240778
X-GitHub-Login: undefined-landmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/qbittorrent.nix b/nixos/modules/services/torrent/qbittorrent.nix
> @@ -172,6 +217,11 @@ in
>          wantedBy = [ "multi-user.target" ];
>          restartTriggers = optionals (cfg.serverConfig != { }) [ configFile ];
>  
> +        preStart = mkIf (cfg.webuiPasswordFile != null) ''

In #503269 the tmpfiles copy was removed. We can rework this a bit now.
