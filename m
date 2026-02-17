From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.11] nixos/qui: init service
Date: Tue, 17 Feb 2026 12:53:27 +0000
Message-ID: <483956.rc2816893742@nixpkgs.nixlore.dev>
In-Reply-To: <483956.rc2812776172@nixpkgs.nixlore.dev>
References: <483956@nixpkgs.nixlore.dev> <483956.rc2812776172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483956#discussion_r2816893742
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

Please fix it on master. We had multiple treewides to migrate all of those usecases over already.
