From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd/networkd: explicitly include networkd config in /etc
Date: Sat, 14 Nov 2026 17:15:31 +0000
Message-ID: <588236.rc4574827696@nixpkgs.nixlore.dev>
In-Reply-To: <588236.patch.75bf60dde811@nixpkgs.nixlore.dev>
References: <588236@nixpkgs.nixlore.dev> <588236.patch.75bf60dde811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588236#discussion_r4574827696
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
> @@ -4345,6 +4343,36 @@ let
> [...]
> +    "80-container-vz.network"
> +    "80-namespace-ns-tun.link"
> +    "80-namespace-ns-tun.network"
> +    "80-namespace-ns.link"
> +    "80-namespace-ns.network"
> +    "80-vm-vt.link"
> +    "80-vm-vt.network"
> +    "80-wifi-adhoc.network"

I think these should only be included if `systemd.package` has been built with networkd support, otherwise these files will not be present in the systemd store path.
Alternatively we only add them when networkd is enabled in the nixos config.

The 99 catch-all seems to always be present.
