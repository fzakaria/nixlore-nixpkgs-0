From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/transmission: convert test to runTest and replace activationScript by systemd service
Date: Thu, 29 Jan 2026 22:01:12 +0000
Message-ID: <484412.rc2743736754@nixpkgs.nixlore.dev>
In-Reply-To: <484412.rc2743596758@nixpkgs.nixlore.dev>
References: <484412@nixpkgs.nixlore.dev> <484412.rc2743596758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484412#discussion_r2743736754
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/transmission.nix b/nixos/modules/services/torrent/transmission.nix
> @@ -357,19 +357,30 @@ in
> [...]
>      # because BindPaths= needs these directories before.
> -    system.activationScripts.transmission-daemon = ''
> -      install -d -m 700 -o '${cfg.user}' -g '${cfg.group}' '${cfg.home}/${settingsDir}'
> -    ''
> -    + optionalString (cfg.downloadDirPermissions != null) ''
> -      install -d -m '${cfg.downloadDirPermissions}' -o '${cfg.user}' -g '${cfg.group}' '${cfg.settings.download-dir}'
> +    systemd.services.transmission-setup = {
> +      enable = false;

Ah, that should've been removed, thanks for noticing! I'll fix that tomorrow morning.
