From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/plymouth: refresh
Date: Wed, 22 Oct 2025 07:13:46 +0000
Message-ID: <454358.rc2450663203@nixpkgs.nixlore.dev>
In-Reply-To: <454358.rc2450002531@nixpkgs.nixlore.dev>
References: <454358@nixpkgs.nixlore.dev> <454358.rc2450002531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454358#discussion_r2450663203
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/plymouth.nix b/nixos/modules/system/boot/plymouth.nix
> @@ -99,6 +111,8 @@ in
>  
>        enable = mkEnableOption "Plymouth boot splash screen";
>  
> +      package = mkPackageOption pkgs "plymouth" { };

I wonder what your usecase is here. Like, I imagine if you're enough of a power user to mess around with the plymouth derivation and other boot stuff, the module should probably not put arbitrary restrictions on the user's overrides more than if it was just your run of the mill package that some random user would want to override to patch a line or two.

How about seeing if systemd was set to something custom, and then let the user go through with it? Not sure whether this should be considered config rather than option normalization.

```nix
finalPackage =
  if lib.elem pkgs.systemd cfg.package # systemd was not overrided by the user
    then cfg.package.override { systemd = config.boot.initrd.systemd.package; }
    else cfg.package;
```
