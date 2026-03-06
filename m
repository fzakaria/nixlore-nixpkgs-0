From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/envfs: fix compatibility with systemd in initrd
Date: Fri, 06 Mar 2026 04:40:08 +0000
Message-ID: <494001.rc2893781325@nixpkgs.nixlore.dev>
In-Reply-To: <494001.patch.3a6f7a60acf4@nixpkgs.nixlore.dev>
References: <494001@nixpkgs.nixlore.dev> <494001.patch.3a6f7a60acf4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494001#discussion_r2893781325
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/envfs.nix b/nixos/modules/tasks/filesystems/envfs.nix
> @@ -24,6 +24,12 @@ let
> [...]
>          }"
>          "nofail"
> +        # Ensure the fuse kernel module is loaded before attempting to
> +        # mount the envfs FUSE filesystem, preventing a race condition
> +        # where systemd tries to mount envfs in parallel before fuse
> +        # is available.
> +        "x-systemd.requires=modprobe@fuse.service"
> +        "x-systemd.after=modprobe@fuse.service"

I don't understand why this is necessary. Opening `/dev/fuse` should cause the `fuse` module to be loaded then and there.
