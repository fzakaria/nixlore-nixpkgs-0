From: "farnoy" <farnoy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bcachefs: run bcachefs-mount-generator in the initrd
Date: Tue, 10 Nov 2026 12:54:23 +0000
Message-ID: <578221.rc4525086543@nixpkgs.nixlore.dev>
In-Reply-To: <578221.rc4524857074@nixpkgs.nixlore.dev>
References: <578221@nixpkgs.nixlore.dev> <578221.rc4524857074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578221#discussion_r4525086543
X-GitHub-Login: farnoy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/bcachefs.nix b/nixos/modules/tasks/filesystems/bcachefs.nix
> @@ -215,6 +215,13 @@ in
>          ];
>  
>          boot.initrd.systemd.packages = [ cfg.package ];
> +        # Link bcachefs-mount-generator to set TimeoutSec=infinity on mounts.
> +        # Versions before 1.39.7 don't read $SYSTEMD_SYSROOT_FSTAB, so they
> +        # would find no filesystems in our initrd.
> +        boot.initrd.systemd.contents = lib.mkIf (lib.versionAtLeast cfg.package.version "1.39.7") {

Someone could override their bcachefs-tools. There are new regressions all the time, but usually there's a patch release for them so I roll forward, personally.
