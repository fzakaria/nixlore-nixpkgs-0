From: "smaeul" <smaeul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/udev: Copy dmi_memory_id only if installed
Date: Thu, 01 Jan 2026 14:37:30 +0000
Message-ID: <475455.rc2656399808@nixpkgs.nixlore.dev>
In-Reply-To: <475455.rc2656399086@nixpkgs.nixlore.dev>
References: <475455@nixpkgs.nixlore.dev> <475455.rc2656399086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475455#discussion_r2656399808
X-GitHub-Login: smaeul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/udev.nix b/nixos/modules/services/hardware/udev.nix
> @@ -462,10 +462,16 @@ in
> [...]
>        "${config.boot.initrd.systemd.package}/lib/udev/ata_id"
>        "${config.boot.initrd.systemd.package}/lib/udev/cdrom_id"
> -      "${config.boot.initrd.systemd.package}/lib/udev/dmi_memory_id"
>        "${config.boot.initrd.systemd.package}/lib/udev/scsi_id"
>        "${config.boot.initrd.systemd.package}/lib/udev/rules.d"
>      ]
> +    ++ lib.optional (
> +      pkgs.stdenv.hostPlatform.isx86

Would something like `# architectures where systemd defines HAVE_DMI` work?
