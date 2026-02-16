From: "undefined-landmark" <undefined-landmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.11] nixos/qui: init service
Date: Mon, 16 Feb 2026 15:24:20 +0000
Message-ID: <483956.rc2812953306@nixpkgs.nixlore.dev>
In-Reply-To: <483956.rc2812776172@nixpkgs.nixlore.dev>
References: <483956@nixpkgs.nixlore.dev> <483956.rc2812776172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483956#discussion_r2812953306
X-GitHub-Login: undefined-landmark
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

Thanks for the feedback. This is something that should be fixed on `master`. As this is a backport, I prefer to leave a change like this be for now.
