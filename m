From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ly: fix default brightness commands
Date: Thu, 08 Jan 2026 13:25:17 +0000
Message-ID: <477749.rc2672352598@nixpkgs.nixlore.dev>
In-Reply-To: <477749.patch.2bf9652389b7@nixpkgs.nixlore.dev>
References: <477749@nixpkgs.nixlore.dev> <477749.patch.2bf9652389b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477749#discussion_r2672352598
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/display-managers/ly.nix b/nixos/modules/services/display-managers/ly.nix
> @@ -45,6 +45,8 @@ let
>      xauth_cmd = lib.optionalString xcfg.enable "${pkgs.xorg.xauth}/bin/xauth";
>      x_cmd = lib.optionalString xcfg.enable xserverWrapper;
>      setup_cmd = dmcfg.sessionData.wrapper;
> +    brightness_up_cmd = "${pkgs.brightnessctl}/bin/brightnessctl -q -n s +10%";

```suggestion
    brightness_up_cmd = "${lib.getExe pkgs.brightnessctl} -q -n s +10%";
```
