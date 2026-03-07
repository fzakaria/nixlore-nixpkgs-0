From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/envfs: fix compatibility with systemd in initrd
Date: Sat, 07 Mar 2026 20:25:31 +0000
Message-ID: <494001.rc2900457984@nixpkgs.nixlore.dev>
In-Reply-To: <494001.rc2893781325@nixpkgs.nixlore.dev>
References: <494001@nixpkgs.nixlore.dev> <494001.rc2893781325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494001#discussion_r2900457984
X-GitHub-Login: ilkecan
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

You're right. The `mount()` syscall triggers `request_module("fs-fuse")` synchronously when encountering an unknown filesystem type, so there's no race window. I wasn't familiar with this mechanism when I included these options from the original workaround.
