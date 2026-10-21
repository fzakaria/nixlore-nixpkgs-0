From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qBittorrent: add configFile option
Date: Wed, 21 Oct 2026 13:17:22 +0000
Message-ID: <545150.rc4337271827@nixpkgs.nixlore.dev>
In-Reply-To: <545150.patch.efb8403c4bae@nixpkgs.nixlore.dev>
References: <545150@nixpkgs.nixlore.dev> <545150.patch.efb8403c4bae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545150#discussion_r4337271827
X-GitHub-Login: tebriel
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

This only works if config file is a derivation, right? But the option sets it to a path.
