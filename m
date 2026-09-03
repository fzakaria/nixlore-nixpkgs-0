From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/udev: include all rules from systemd in /etc
Date: Thu, 03 Sep 2026 15:58:54 +0000
Message-ID: <559314.rc3926296150@nixpkgs.nixlore.dev>
In-Reply-To: <559314.rc3922445073@nixpkgs.nixlore.dev>
References: <559314@nixpkgs.nixlore.dev> <559314.rc3922445073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559314#discussion_r3926296150
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/udev.nix b/nixos/modules/services/hardware/udev.nix
> @@ -60,7 +53,7 @@ let
>            # We only include the out output here to avoid needing to include all
>            # other outputs in the installer tests as well
>            # We only need the udevadm command anyway
> -          pkgs.buildPackages.systemdMinimal.out
> +          config.systemd.package.out

No I'm not copying from it. I'm introducing new rules from config.systemd.package by using services.udev.packages. However if I'm setting a newer systemd version via config (and this newer version introduces new builtins) the udevadm check fails. So I can't use your solutions. 

Nonetheless, you're of course right that this would break cross building.
