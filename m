From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/plymouth: refresh
Date: Wed, 22 Oct 2025 05:51:49 +0000
Message-ID: <454358.rc2450509198@nixpkgs.nixlore.dev>
In-Reply-To: <454358.rc2450002531@nixpkgs.nixlore.dev>
References: <454358@nixpkgs.nixlore.dev> <454358.rc2450002531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454358#discussion_r2450509198
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/plymouth.nix b/nixos/modules/system/boot/plymouth.nix
> @@ -99,6 +111,8 @@ in
>  
>        enable = mkEnableOption "Plymouth boot splash screen";
>  
> +      package = mkPackageOption pkgs "plymouth" { };

I don't think allowing to override Systemd with smth different from `boot.initrd.systemd.package` here is a good idea:
- inconsistent behaviour risk (i have no idea how fine it is to mix up different Systemd versions/variants in initrd)
- larger initrd size (and /boot is usually pretty constrained)

Maybe have `apply = x: x.override { systemd = config.boot.initrd.systemd.package; };` instead?
