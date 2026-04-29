From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Reinstate boot counting
Date: Wed, 29 Apr 2026 15:23:24 +0000
Message-ID: <447173.rc3162152187@nixpkgs.nixlore.dev>
In-Reply-To: <447173.rc3157833879@nixpkgs.nixlore.dev>
References: <447173@nixpkgs.nixlore.dev> <447173.rc3157833879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447173#discussion_r3162152187
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
> @@ -380,31 +511,67 @@ def install_bootloader(args: argparse.Namespace) -> None:
> [...]
>          # If the user later unsets xbootldrMountPoint, entries in XBOOTLDR will not be cleaned up
>          # automatically, as we don't have information about the mount point anymore.
>          cleanup_esp()
>  
> +    # Garbage-collect stale kernels/initrds/entries before re-populating extra
> +    # files, so that user-supplied extraEntries (which may also live under
> +    # loader/entries and start with `nixos-`) are not removed again.
> +    garbage_collect(gc_roots)

Fixed this now, as well as a separate issue with how we were handling initrd secrets that I noticed while working on the first commit.
