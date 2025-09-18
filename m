From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/phpfpm: add support for LoadCredential
Date: Thu, 18 Sep 2025 08:20:39 +0000
Message-ID: <442340.rc2358009017@nixpkgs.nixlore.dev>
In-Reply-To: <442340.patch.f44c900544cd@nixpkgs.nixlore.dev>
References: <442340@nixpkgs.nixlore.dev> <442340.patch.f44c900544cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442340#discussion_r2358009017
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/phpfpm/default.nix b/nixos/modules/services/web-servers/phpfpm/default.nix
> @@ -287,6 +302,24 @@ in
> [...]
> +                mount
> +              ];
> +              text = ''
> +                if [ -v CREDENTIALS_DIRECTORY ]; then
> +                  OLD_CREDENTIALS_DIRECTORY="$CREDENTIALS_DIRECTORY"
> +                  export CREDENTIALS_DIRECTORY="/tmp''${CREDENTIALS_DIRECTORY}"
> +                  mkdir -p "$CREDENTIALS_DIRECTORY"
> +                  mount -t tmpfs -o size=1M,nodev,nosuid,noexec,mode=500,uid="$(id -u "${poolOpts.user}")",gid="$(id -g "${poolOpts.group}")" tmpfs "$CREDENTIALS_DIRECTORY"

While systemd removes contents in here, have you also checked if the tmpfs is correctly unmounted?
