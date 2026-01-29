From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/transmission: convert test to runTest and replace activationScript by systemd service
Date: Thu, 29 Jan 2026 21:48:23 +0000
Message-ID: <484412.rc2743696677@nixpkgs.nixlore.dev>
In-Reply-To: <484412.patch.314c91281134@nixpkgs.nixlore.dev>
References: <484412@nixpkgs.nixlore.dev> <484412.patch.314c91281134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484412#discussion_r2743696677
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/transmission.nix b/nixos/modules/services/torrent/transmission.nix
> @@ -357,19 +357,30 @@ in
> [...]
> -      install -d -m 700 -o '${cfg.user}' -g '${cfg.group}' '${cfg.home}/${settingsDir}'
> -    ''
> -    + optionalString (cfg.downloadDirPermissions != null) ''
> -      install -d -m '${cfg.downloadDirPermissions}' -o '${cfg.user}' -g '${cfg.group}' '${cfg.settings.download-dir}'
> +    systemd.services.transmission-setup = {
> +      enable = false;
> +      before = [ "transmission.service" ];
> +      partOf = [ "transmission.service" ];

I would have expected `wantedBy=`, but that does not harm to also stop/restart with `transmission.service`.
