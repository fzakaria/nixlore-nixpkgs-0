From: "undefined-landmark" <undefined-landmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qBittorrent: add configFile option
Date: Thu, 22 Oct 2026 08:32:41 +0000
Message-ID: <545150.rc4346181942@nixpkgs.nixlore.dev>
In-Reply-To: <545150.rc4337271827@nixpkgs.nixlore.dev>
References: <545150@nixpkgs.nixlore.dev> <545150.rc4337271827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545150#discussion_r4346181942
X-GitHub-Login: undefined-landmark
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

Good catch! Based on https://search.nixos.org/options?channel=26.05&query=restartTriggers&type=options I'd think a path also works. However that would imply that we only want to restart if the path changes. This might happen rarely or not at all.

In this case we would want to restart if the content of the file changes. Not sure if that's possible to implement, or the way to go?
