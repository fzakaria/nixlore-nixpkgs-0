From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/udev: include all rules from systemd in /etc
Date: Thu, 03 Sep 2026 16:27:28 +0000
Message-ID: <559314.rc3926523256@nixpkgs.nixlore.dev>
In-Reply-To: <559314.rc3922445073@nixpkgs.nixlore.dev>
References: <559314@nixpkgs.nixlore.dev> <559314.rc3922445073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559314#discussion_r3926523256
X-GitHub-Login: GrimmTheShrimp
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

Then i do not understand why you need to modify the udev rule collection logic at all? If you don't inject `config.systemd.package` during collection then this part should stay basically identical except also matching `*.rules` in the loop? I suppose hating udev check here on a `versionAtLeast` to ensure the udevadm you use for checking is sufficiently new would make sense, but not the rest.
