From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ly: fix shell session outputs being piped to syslog
Date: Thu, 24 Jul 2025 11:37:37 +0000
Message-ID: <427541.rc2228264774@nixpkgs.nixlore.dev>
In-Reply-To: <427541.patch.b3f5cd0ba8e7@nixpkgs.nixlore.dev>
References: <427541@nixpkgs.nixlore.dev> <427541.patch.b3f5cd0ba8e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427541#discussion_r2228264774
X-GitHub-Login: illdefined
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

I tend to use `pkgs.writeShellApplication` because it sets `errexit`, `nounset` and `pipefail`, and runs ShellCheck on the script, but it can be bit annoying, insisting to place the script in `/bin`.
