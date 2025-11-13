From: "shelvacu" <shelvacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/jellyfin: add hardware transcode options to module
Date: Thu, 13 Nov 2025 19:02:10 +0000
Message-ID: <457987.rc2524610697@nixpkgs.nixlore.dev>
In-Reply-To: <457987.patch.5c13ef0f43af@nixpkgs.nixlore.dev>
References: <457987@nixpkgs.nixlore.dev> <457987.patch.5c13ef0f43af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457987#discussion_r2524610697
X-GitHub-Login: shelvacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/jellyfin.nix b/nixos/modules/services/misc/jellyfin.nix
> @@ -121,6 +351,10 @@ in
>            UMask = "0077";
>            WorkingDirectory = cfg.dataDir;
>            ExecStart = "${getExe cfg.package} --datadir '${cfg.dataDir}' --configdir '${cfg.configDir}' --cachedir '${cfg.cacheDir}' --logdir '${cfg.logDir}'";
> +          ExecStartPre = lib.optionals cfg.hardwareAcceleration.enable [
> +            "${pkgs.coreutils}/bin/mkdir -p ${cfg.configDir}"

mkdir shouldn't be necessary, configDir is created with `systemd.tmpfiles` above
