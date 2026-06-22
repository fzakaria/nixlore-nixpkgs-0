From: "undefined-landmark" <undefined-landmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/qui: configure via environment variables
Date: Mon, 22 Jun 2026 17:04:28 +0000
Message-ID: <533995.rc3454069708@nixpkgs.nixlore.dev>
In-Reply-To: <533995.patch.f03d4697d2b6@nixpkgs.nixlore.dev>
References: <533995@nixpkgs.nixlore.dev> <533995.patch.f03d4697d2b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533995#discussion_r3454069708
X-GitHub-Login: undefined-landmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/qui.nix b/nixos/modules/services/torrent/qui.nix
> @@ -103,89 +164,93 @@ in
> [...]
> -    };
> +          StateDirectory = mkIf (cfg.settings.dataDir == "/var/lib/qui") "%N";
> +          StateDirectoryMode = "0700";
>  
> -    networking.firewall = mkIf cfg.openFirewall {
> -      allowedTCPPorts = [ cfg.settings.port ];
> -    };
> +          ExecStartPre = "${getExe cfg.package} generate-config --config-dir ${cfg.settings.dataDir}";

Nit: what would happen if we don't `generate-config` before serving? It doesn't overwrite existing configs. And if there is no config qui will generate it by itself probably?
