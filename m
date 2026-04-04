From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: completely remove systemd-udev-settle.service
Date: Sat, 04 Apr 2026 18:47:47 +0000
Message-ID: <504510.rc3035914523@nixpkgs.nixlore.dev>
In-Reply-To: <504510.patch.35c3b96ba868@nixpkgs.nixlore.dev>
References: <504510@nixpkgs.nixlore.dev> <504510.patch.35c3b96ba868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504510#discussion_r3035914523
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
> @@ -189,6 +181,11 @@ let
>        serviceConfig = {
>          Type = "oneshot";
>          RemainAfterExit = true;
> +        # We wait for the udev events queue to empty in the *hope* that the
> +        # devices needed by the pool become available. This is terribly broken
> +        # and essentially no better than a random sleep(), but we can't do any
> +        # better, see upstream issue https://github.com/openzfs/zfs/issues/10891
> +        ExecStartPre = "${lib.getExe' pkgs.systemd "udevadm"} settle --timeout=180";

honestly I'm tempted to just remove this from ZFS as well and see what happens. The import script already has a wait loop to keep trying until devices appear.
