From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/libvirtd: add dbus support
Date: Sun, 07 Dec 2025 19:38:46 +0000
Message-ID: <452735.rc2596547183@nixpkgs.nixlore.dev>
In-Reply-To: <452735.rc2596358734@nixpkgs.nixlore.dev>
References: <452735@nixpkgs.nixlore.dev> <452735.rc2596358734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452735#discussion_r2596547183
X-GitHub-Login: andre4ik3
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

It's a [build-time setting](https://gitlab.com/libvirt/libvirt-dbus/-/blob/master/meson.build?ref_type=heads#L79), I can change it if needed. Just that `libvirtdbus` is the default username.
