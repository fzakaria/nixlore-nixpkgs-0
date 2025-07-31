From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/transmission: always create required dirs
Date: Thu, 31 Jul 2025 15:21:32 +0000
Message-ID: <429181.rc2245703336@nixpkgs.nixlore.dev>
In-Reply-To: <429181.patch.3f0d1909eceb@nixpkgs.nixlore.dev>
References: <429181@nixpkgs.nixlore.dev> <429181.patch.3f0d1909eceb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429181#discussion_r2245703336
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/transmission.nix b/nixos/modules/services/torrent/transmission.nix
> @@ -341,8 +341,7 @@ in
>      # because BindPaths= needs these directories before.
>      system.activationScripts.transmission-daemon = ''
>        install -d -m 700 -o '${cfg.user}' -g '${cfg.group}' '${cfg.home}/${settingsDir}'
> -    ''
> -    + optionalString (cfg.downloadDirPermissions != null) ''
> +

The commands below will fail if `downloadDirPermissions` is set to `null` explicitely. Maybe change the type to `types.str` or keep this conditional?
