From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/libvirtd: add dbus support
Date: Sun, 07 Dec 2025 03:34:11 +0000
Message-ID: <452735.rc2595897683@nixpkgs.nixlore.dev>
In-Reply-To: <452735.rc2595492292@nixpkgs.nixlore.dev>
References: <452735@nixpkgs.nixlore.dev> <452735.rc2595492292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452735#discussion_r2595897683
X-GitHub-Login: andre4ik3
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

Libvirt comes with its own systemd service file, that needs to go into `systemd.packages` so it gets picked up by systemd, no? The D-Bus service activates the systemd service.
