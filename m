From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/libvirtd: add dbus support
Date: Sun, 07 Dec 2025 14:46:06 +0000
Message-ID: <452735.rc2596359490@nixpkgs.nixlore.dev>
In-Reply-To: <452735.patch.e614cf9e5bd5@nixpkgs.nixlore.dev>
References: <452735@nixpkgs.nixlore.dev> <452735.patch.e614cf9e5bd5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452735#discussion_r2596359490
X-GitHub-Login: Aleksanaa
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

`share/dbus-1/services/org.libvirt.service` and `share/dbus-1/system-services/org.libvirt.service` still have `Exec=/bin/false`. I wonder if this would affect us?
