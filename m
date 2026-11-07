From: "michaelvanstraten" <michaelvanstraten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qBittorrent: add configFile option
Date: Sat, 07 Nov 2026 18:12:26 +0000
Message-ID: <545150.rc4503157811@nixpkgs.nixlore.dev>
In-Reply-To: <545150.rc4337271827@nixpkgs.nixlore.dev>
References: <545150@nixpkgs.nixlore.dev> <545150.rc4337271827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545150#discussion_r4503157811
X-GitHub-Login: michaelvanstraten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/qbittorrent.nix b/nixos/modules/services/torrent/qbittorrent.nix
> @@ -170,16 +186,20 @@ in
>            "nss-lookup.target"
>          ];
>          wantedBy = [ "multi-user.target" ];
> -        restartTriggers = optionals (cfg.serverConfig != { }) [ configFile ];
> +        restartTriggers =
> +          optionals (cfg.serverConfig != { }) [ generatedConfigFile ]
> +          ++ optionals (cfg.configFile != null) [ cfg.configFile ];

Yeah, this doesn't work. I am fin with just merging as is and have people deal with it. If someone has a suggestion please patch it in.
