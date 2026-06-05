From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ly: settings with typed options
Date: Fri, 05 Jun 2026 01:44:33 +0000
Message-ID: <469020.rc3359847524@nixpkgs.nixlore.dev>
In-Reply-To: <469020.patch.dea39fe3dce6@nixpkgs.nixlore.dev>
References: <469020@nixpkgs.nixlore.dev> <469020.patch.dea39fe3dce6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469020#discussion_r3359847524
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/display-managers/ly.nix b/nixos/modules/services/display-managers/ly.nix
> @@ -28,40 +24,56 @@ let
> [...]
> -    x_cmd = lib.optionalString xcfg.enable xserverWrapper;
> -    setup_cmd = dmcfg.sessionData.wrapper;
> +    setup_cmd = "${dmcfg.sessionData.wrapper}";
>      brightness_up_cmd = "${lib.getExe pkgs.brightnessctl} -q -n s +10%";
>      brightness_down_cmd = "${lib.getExe pkgs.brightnessctl} -q -n s 10%-";
>    }
> +  // optionalAttrs (!xcfg.enable) {
> +    waylandsessions = "${dmcfg.sessionData.desktops}/share/wayland-sessions";

```suggestion
    waylandsessions = "${dmcfg.sessionData.desktops}/share/wayland-sessions";
```
I think it's perfectly OK to set `config.services.xserver.enable = true` but still want to be able start a Wayland compositor from `ly`.
