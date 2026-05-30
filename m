From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/logrotate: Fix the config file check phase regex for create/createolddir
Date: Sat, 30 May 2026 09:39:00 +0000
Message-ID: <525600.rc3328521375@nixpkgs.nixlore.dev>
In-Reply-To: <525600.rc3325471660@nixpkgs.nixlore.dev>
References: <525600@nixpkgs.nixlore.dev> <525600.rc3325471660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525600#discussion_r3328521375
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/logging/logrotate.nix b/nixos/modules/services/logging/logrotate.nix
> @@ -91,9 +91,9 @@ let
>        # files required to exist also won't be present, so missingok is forced.
>        user=$(${pkgs.buildPackages.coreutils}/bin/id -un)
>        group=$(${pkgs.buildPackages.coreutils}/bin/id -gn)
> -      sed -e "s/\bsu\s.*/su $user $group/" \
> -          -e "s/\b\(create\s\+[0-9]*\s*\|createolddir\s\+[0-9]*\s\+\).*/\1$user $group/" \
> -          -e "1imissingok" -e "s/\bnomissingok\b//" \
> +      sed -E -e "s/\bsu\s.*/su $user $group/" \
> +             -e "s/\b((create|createolddir)\b(\s+[0-9]+)?).*/\1 $user $group/" \

According to the man page and my testing, the `mode` parameter is optional (all parameters are). For `create` it's inherited from the original log file and `createolddir` defaults it to `0755`.
