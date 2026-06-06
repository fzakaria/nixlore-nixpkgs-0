From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ly: settings with typed options
Date: Sat, 06 Jun 2026 13:54:04 +0000
Message-ID: <469020.rc3367460594@nixpkgs.nixlore.dev>
In-Reply-To: <469020.patch.dea39fe3dce6@nixpkgs.nixlore.dev>
References: <469020@nixpkgs.nixlore.dev> <469020.patch.dea39fe3dce6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469020#discussion_r3367460594
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/display-managers/ly.nix b/nixos/modules/services/display-managers/ly.nix
> @@ -28,40 +24,56 @@ let
> [...]
>      term_reset_cmd = "${pkgs.ncurses}/bin/tput reset";
>      term_restore_cursor_cmd = "${pkgs.ncurses}/bin/tput cnorm";
> -    waylandsessions = "${dmcfg.sessionData.desktops}/share/wayland-sessions";
> -    xsessions = "${dmcfg.sessionData.desktops}/share/xsessions";
> -    xauth_cmd = lib.optionalString xcfg.enable "${pkgs.xauth}/bin/xauth";
> -    x_cmd = lib.optionalString xcfg.enable xserverWrapper;
> -    setup_cmd = dmcfg.sessionData.wrapper;
> +    setup_cmd = "${dmcfg.sessionData.wrapper}";

```suggestion
    setup_cmd = dmcfg.sessionData.wrapper;
```
