From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/libvirtd: add dbus support
Date: Sun, 07 Dec 2025 14:44:34 +0000
Message-ID: <452735.rc2596358734@nixpkgs.nixlore.dev>
In-Reply-To: <452735.patch.e614cf9e5bd5@nixpkgs.nixlore.dev>
References: <452735@nixpkgs.nixlore.dev> <452735.patch.e614cf9e5bd5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452735#discussion_r2596358734
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/libvirtd.nix b/nixos/modules/virtualisation/libvirtd.nix
> @@ -426,15 +431,28 @@ in
> [...]
> +        };
> +        groups = {
> +          libvirtd.gid = config.ids.gids.libvirtd;
> +          qemu-libvirtd.gid = config.ids.gids.qemu-libvirtd;
> +        };
> +      }
> +      (lib.mkIf cfg.dbus.enable {
> +        users.libvirtdbus = {

This user name is hardcoded in `share/dbus-1/system.d/org.libvirt.conf` and `share/polkit-1/rules.d/libvirt-dbus.rules`.
