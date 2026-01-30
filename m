From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wireless: add enableHardening option
Date: Fri, 30 Jan 2026 12:59:41 +0000
Message-ID: <484382.rc2746155929@nixpkgs.nixlore.dev>
In-Reply-To: <484382.patch.4006a9b21c61@nixpkgs.nixlore.dev>
References: <484382@nixpkgs.nixlore.dev> <484382.patch.4006a9b21c61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484382#discussion_r2746155929
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wpa_supplicant.nix b/nixos/modules/services/networking/wpa_supplicant.nix
> @@ -123,7 +123,24 @@ let
> [...]
> +            "+${pkgs.coreutils}/bin/chown -R wpa_supplicant:wpa_supplicant /etc/wpa_supplicant"
> +          ]
> +          ++ lib.optionals cfg.userControlled [
> +            # set up client sockets directory
> +            "+${pkgs.coreutils}/bin/mkdir /run/wpa_supplicant/client"
> +            "+${pkgs.coreutils}/bin/chown wpa_supplicant:wpa_supplicant /run/wpa_supplicant/client"
> +            "+${pkgs.coreutils}/bin/chmod g=u /run/wpa_supplicant/client"
> +          ];

Those should really be in tmpfiles 😓
