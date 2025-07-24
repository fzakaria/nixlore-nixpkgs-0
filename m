From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ly: fix shell session outputs being piped to syslog
Date: Thu, 24 Jul 2025 20:01:28 +0000
Message-ID: <427541.rc2229462382@nixpkgs.nixlore.dev>
In-Reply-To: <427541.rc2228269432@nixpkgs.nixlore.dev>
References: <427541@nixpkgs.nixlore.dev> <427541.rc2228269432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427541#discussion_r2229462382
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/display-managers/ly.nix b/nixos/modules/services/display-managers/ly.nix
> @@ -33,6 +33,42 @@ let
>      exec systemd-cat -t xserver-wrapper ${xdmcfg.xserverBin} ${toString xdmcfg.xserverArgs} "$@"
>    '';
>  
> +  # handle shell sessions, otherwise call the default xsession-wrapper
> +  sessionWrapper = pkgs.writeScript "xsession-wrapper" ''
> +     #! ${pkgs.bash}/bin/bash

again, I just adopted https://github.com/NixOS/nixpkgs/blob/bd59d6740b8b3b587b0cb2a56fd7569bf259418b/nixos/modules/services/x11/display-managers/default.nix#L64
