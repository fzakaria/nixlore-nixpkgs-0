From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/libvirtd: add dbus support
Date: Sat, 06 Dec 2025 21:19:43 +0000
Message-ID: <452735.rc2595492292@nixpkgs.nixlore.dev>
In-Reply-To: <452735.patch.e614cf9e5bd5@nixpkgs.nixlore.dev>
References: <452735@nixpkgs.nixlore.dev> <452735.patch.e614cf9e5bd5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452735#discussion_r2595492292
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/libvirtd.nix b/nixos/modules/virtualisation/libvirtd.nix
> @@ -449,7 +467,7 @@ in
>  
>      services.firewalld.packages = [ cfg.package ];
>  
> -    systemd.packages = [ cfg.package ];
> +    systemd.packages = [ cfg.package ] ++ lib.optional cfg.dbus.enable cfg.dbus.package;

AFAIK this is usually only done when the package includes a tool like `virsh`, if `libvirt-dbus` is only a daemon this shouldn't be necessary.
