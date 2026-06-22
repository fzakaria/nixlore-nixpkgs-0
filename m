From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/qui: configure via environment variables
Date: Mon, 22 Jun 2026 19:24:44 +0000
Message-ID: <533995.rc3454891534@nixpkgs.nixlore.dev>
In-Reply-To: <533995.rc3454069708@nixpkgs.nixlore.dev>
References: <533995@nixpkgs.nixlore.dev> <533995.rc3454069708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533995#discussion_r3454891534
X-GitHub-Login: connor-grady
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

I should have mentioned this in the PR body, because I really want to drop this line too. I was thinking the same way initially, and the issues only surfaced when I was running the tests. There are basically 3 constraints:

1. `qui serve` does *not* generate the `config.toml` when `--config-dir` is passed. ([link](https://github.com/autobrr/qui/blob/667d6541963a1e809b5a6f77a8ac2e8682d2202c/internal/config/config.go#L147-L173))
2. If `--config-dir=/foo/bar` is passed, then `qui serve` will only look for the config at `/foo/bar/config.toml`. If the file doesn't exist, qui crashes. ([link](https://github.com/autobrr/qui/blob/667d6541963a1e809b5a6f77a8ac2e8682d2202c/internal/config/config.go#L744-L758))
3. If `--config-dir` is not passed, then `qui serve` only looks for the config in `$XDG_CONFIG_HOME/qui/config.toml` (or `~/.config/qui/config.toml` if `XDG_CONFIG_HOME` isn't set). ([link](https://github.com/autobrr/qui/blob/667d6541963a1e809b5a6f77a8ac2e8682d2202c/internal/config/config.go#L620-L650))

Luckily, [`qui generate-config` is idempotent](https://github.com/autobrr/qui/blob/667d6541963a1e809b5a6f77a8ac2e8682d2202c/internal/config/config.go#L438-L442), so it does what we want. If you have a better idea though, I'd be very happy to drop the `ExecStartPre`.
