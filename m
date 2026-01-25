From: "undefined-landmark" <undefined-landmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbittorrent: copy config instead of symlinking to nix store
Date: Sun, 25 Jan 2026 17:14:41 +0000
Message-ID: <482534.rc2725743949@nixpkgs.nixlore.dev>
In-Reply-To: <482534.patch.cfd371b383d4@nixpkgs.nixlore.dev>
References: <482534@nixpkgs.nixlore.dev> <482534.patch.cfd371b383d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482534#discussion_r2725743949
X-GitHub-Login: undefined-landmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/qbittorrent.nix b/nixos/modules/services/torrent/qbittorrent.nix
> @@ -176,6 +173,17 @@ in
> [...]
> +            (pkgs.writeShellScript "qbittorrent-prestart" ''
> +              set -eu
> +              # Ensure config directory exists
> +              install -d -m 700 '${configDir}'
> +              # Remove old symlink/file (handles migration from tmpfiles L+ symlink)
> +              rm -f '${runtimeConfigFile}'
> +              # Copy declarative config to runtime location
> +              install -m 600 '${configFile}' '${runtimeConfigFile}'

Wouldn't this line suffice? As the config dir is already created with the `systemd.tmpfiles` and we can simply overwrite the current config/symlink if the user is using a declarative config?
