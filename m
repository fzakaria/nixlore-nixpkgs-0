From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd/networkd: explicitly include networkd config in /etc
Date: Sat, 14 Nov 2026 17:28:11 +0000
Message-ID: <588236.rc4574868285@nixpkgs.nixlore.dev>
In-Reply-To: <588236.rc4574827696@nixpkgs.nixlore.dev>
References: <588236@nixpkgs.nixlore.dev> <588236.rc4574827696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588236#discussion_r4574868285
X-GitHub-Login: nikstur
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

> I think these should only be included if systemd.package has been built with networkd support

Makes sense.

> I also wonder if we want these in the initrd?

Status quo is that systemd can access them. Tbh, my goal is to first get rid of the patch by replicating the same functionality and then we (or someone more familiar with networkd) can optimize this further.
