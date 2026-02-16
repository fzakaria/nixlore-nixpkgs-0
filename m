From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.11] nixos/qui: init service
Date: Mon, 16 Feb 2026 14:45:33 +0000
Message-ID: <483956.rc2812776172@nixpkgs.nixlore.dev>
In-Reply-To: <483956.patch.4c30a04f8c1e@nixpkgs.nixlore.dev>
References: <483956@nixpkgs.nixlore.dev> <483956.patch.4c30a04f8c1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483956#discussion_r2812776172
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/qui.nix b/nixos/modules/services/torrent/qui.nix
> @@ -0,0 +1,191 @@
> [...]
> +        Group = cfg.group;
> +
> +        LoadCredential = "sessionSecret:${cfg.secretFile}";
> +        Environment = [ "QUI__SESSION_SECRET_FILE=%d/sessionSecret" ];
> +        StateDirectory = "qui";
> +
> +        ExecStartPre = ''
> +          ${pkgs.coreutils}/bin/install -m 600 '${configFile}' '%S/qui/config.toml'

This should really use tmpfiles
