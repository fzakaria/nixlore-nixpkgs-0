From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Reinstate boot counting
Date: Tue, 28 Apr 2026 23:37:28 +0000
Message-ID: <447173.rc3157833879@nixpkgs.nixlore.dev>
In-Reply-To: <447173.patch.9eb570f45319@nixpkgs.nixlore.dev>
References: <447173@nixpkgs.nixlore.dev> <447173.patch.9eb570f45319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447173#discussion_r3157833879
X-GitHub-Login: ElvishJerricco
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

Actually, I just realized, this is going to regress on `ENOSPC`. Previously, we would delete the obsolete generations' files before adding new ones, which meant that if `/boot` was full enough that the new files wouldn't fit, room would be made beforehand. By adding the files in `write_entry` and removing them later in `garbage_collect`, we're going to fill up before we make room, right?

Granted, technically, there was a different issue with the old code: if the system nix profile somehow got out of sync with the boot partition (by managing it outside of nixos-rebuild or something) such that all the generations on the boot partition have been removed from the profile, then the old code would have deleted every generation from the boot partition before creating new ones, leaving a brief moment where there is no bootable entry and a crash would leave the system unbootable. The code you have here now doesn't have this problem, since the new entries are always added to the boot partition first. But I think this scenario is substantially more niche than `ENOSPC`.

There's at least one more problem with space, unrelated to this PR, where there has to be space for the `bootctl update` to work. I'm not really sure how we ought to be handling all of these things though. It's tempting to say that we should leave all of this broken in the same ways that it has been for a long time, rather than regressing in the most common fail case (`ENOSPC` when copying boot entries). But I'm really not sure. Maybe the regression is ok since we need a more comprehensive fix anyway?
