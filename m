From: "ninofaivre" <ninofaivre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/phpfpm: add support for LoadCredential
Date: Wed, 24 Sep 2025 16:19:44 +0000
Message-ID: <442340.rc2376343244@nixpkgs.nixlore.dev>
In-Reply-To: <442340.rc2358009017@nixpkgs.nixlore.dev>
References: <442340@nixpkgs.nixlore.dev> <442340.rc2358009017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442340#discussion_r2376343244
X-GitHub-Login: ninofaivre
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

I added a simple test case in the latest commit which just test that phpfpm worker is able to read the credential.
I simplified a lot my solution for it, it is now only a remount of CREDENTIALS_DIRECTORY with a slight change in options. I don't think a cleanup check is needed anymore as there is no more copy of credentials, nor new mount (just changing options of the already existing one). I can still add it if you want (would be easy from host perspective, not so from systemd service).
