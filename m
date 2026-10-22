From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qBittorrent: add configFile option
Date: Thu, 22 Oct 2026 13:18:43 +0000
Message-ID: <545150.rc4348801036@nixpkgs.nixlore.dev>
In-Reply-To: <545150.rc4337271827@nixpkgs.nixlore.dev>
References: <545150@nixpkgs.nixlore.dev> <545150.rc4337271827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545150#discussion_r4348801036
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

`restartTriggers` is, if I'm reading correctly, [just a file with `toString` called](https://github.com/NixOS/nixpkgs/blob/nixos-26.05/nixos/lib/systemd-lib.nix#L609-L614) on all the triggers. So yes if the path changes or the string representation of the item changes that will cause a restart.

Using [systemd.path](https://www.freedesktop.org/software/systemd/man/latest/systemd.path.html) could work in some cases with `PathChanged` or `PathModified` triggers and then restarting the related unit on those events.

The biggest issue I've seen with both of these approaches is secrets-management tools like agenix use a symlink for the `.path` attribute, so the `path` value itself never changes and `PathChanged` and `PathModified` both also do not trigger when the value a symlink points to changes.

I've not read into sops but if it handles secrets in a similar way neither of these options will help.
