From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ly: fix shell session outputs being piped to syslog
Date: Sat, 13 Dec 2025 20:38:20 +0000
Message-ID: <427541.rc2616517340@nixpkgs.nixlore.dev>
In-Reply-To: <427541.patch.b3f5cd0ba8e7@nixpkgs.nixlore.dev>
References: <427541@nixpkgs.nixlore.dev> <427541.patch.b3f5cd0ba8e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427541#discussion_r2616517340
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/display-managers/ly.nix b/nixos/modules/services/display-managers/ly.nix
> @@ -33,6 +33,41 @@ let
>      exec systemd-cat -t xserver-wrapper ${xdmcfg.xserverBin} ${toString xdmcfg.xserverArgs} "$@"
>    '';
>  
> +  # handle shell sessions, otherwise call the default xsession-wrapper
> +  sessionWrapper = pkgs.writeScript "xsession-wrapper" ''

```suggestion
  sessionWrapper = pkgs.writeShellScript "xsession-wrapper" ''
```
