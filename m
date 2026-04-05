From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/drupal: refactor sites dir interface
Date: Sun, 05 Apr 2026 09:10:30 +0000
Message-ID: <506644.rc3036623272@nixpkgs.nixlore.dev>
In-Reply-To: <506644.patch.f2cfbe07c399@nixpkgs.nixlore.dev>
References: <506644@nixpkgs.nixlore.dev> <506644.patch.f2cfbe07c399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506644#discussion_r3036623272
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/drupal.nix b/nixos/modules/services/web-apps/drupal.nix
> @@ -385,27 +468,36 @@ in
> [...]
>                  set -e
>  
> -                if [ ! -d "${cfg.stateDir}/sites" ]; then
> -                  echo "Preparing sites directory..."
> -                  cp -r "${cfg.package}/share/php/${cfg.package.pname}/sites" "${cfg.stateDir}"
> -                fi
> +                echo "Updating the sites directory for ${hostName}..."
> +                cp -a -u "${sites hostName cfg}/sites/." "${cfg.stateDir}/sites/"

Perhaps `rsync` would be a better option here ?
