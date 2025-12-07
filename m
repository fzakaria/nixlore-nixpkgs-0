From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/libvirtd: add dbus support
Date: Sun, 07 Dec 2025 19:36:10 +0000
Message-ID: <452735.rc2596545155@nixpkgs.nixlore.dev>
In-Reply-To: <452735.rc2596359490@nixpkgs.nixlore.dev>
References: <452735@nixpkgs.nixlore.dev> <452735.rc2596359490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452735#discussion_r2596545155
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/libvirtd.nix b/nixos/modules/virtualisation/libvirtd.nix
> @@ -629,5 +647,7 @@ in
>        (mkIf cfg.nss.enable (mkOrder 430 [ "libvirt" ]))
>        (mkIf cfg.nss.enableGuest (mkOrder 432 [ "libvirt_guest" ]))
>      ];
> +
> +    services.dbus.packages = lib.optional cfg.dbus.enable cfg.dbus.package;

No because the `Exec` is just a placeholder/fallback if systemd isnt't present or the D-Bus is started without systemd activation support. By default it should instead always load the systemd service specified by `SystemdService` which is the systemd `libvirt-dbus.service`.
