From: "undefined-landmark" <undefined-landmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbittorrent: copy config instead of symlinking to nix store
Date: Tue, 03 Mar 2026 09:30:47 +0000
Message-ID: <482534.rc2877123676@nixpkgs.nixlore.dev>
In-Reply-To: <482534.patch.cfd371b383d4@nixpkgs.nixlore.dev>
References: <482534@nixpkgs.nixlore.dev> <482534.patch.cfd371b383d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482534#discussion_r2877123676
X-GitHub-Login: undefined-landmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/qbittorrent.nix b/nixos/modules/services/torrent/qbittorrent.nix
> @@ -170,7 +169,7 @@ in
>            "nss-lookup.target"
>          ];
>          wantedBy = [ "multi-user.target" ];
> -        restartTriggers = optionals (cfg.serverConfig != { }) [ configFile ];
> +        restartTriggers = optionals (cfg.serverConfig != { }) [ (gendeepINI cfg.serverConfig) ];

We repeat line 159 here. We could create a variable, e.g. `configContent`, in the let block. That variable can than be used in both this line and in line 159.
