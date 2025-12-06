From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/libvirtd: add dbus support
Date: Sat, 06 Dec 2025 21:09:42 +0000
Message-ID: <452735.rc2595463986@nixpkgs.nixlore.dev>
In-Reply-To: <452735.patch.e614cf9e5bd5@nixpkgs.nixlore.dev>
References: <452735@nixpkgs.nixlore.dev> <452735.patch.e614cf9e5bd5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452735#discussion_r2595463986
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/libvirtd.nix b/nixos/modules/virtualisation/libvirtd.nix
> @@ -394,6 +394,11 @@ in
>          The backend used to setup virtual network firewall rules.
>        '';
>      };
> +
> +    dbus = {
> +      enable = lib.mkEnableOption "exposing libvirtd APIs over D-Bus";
> +      package = lib.mkPackageOption pkgs "libvirt-dbus" { };

```suggestion
      enable = mkEnableOption "exposing libvirtd APIs over D-Bus";
      package = mkPackageOption pkgs "libvirt-dbus" { };
```
Nitpick and normally I'd suggest the opposite, but since the rest of the file uses `with lib;` I'd probably do this for consistency
