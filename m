From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Reinstate boot counting
Date: Tue, 28 Apr 2026 23:48:12 +0000
Message-ID: <447173.rc3157865947@nixpkgs.nixlore.dev>
In-Reply-To: <447173.rc3157833879@nixpkgs.nixlore.dev>
References: <447173@nixpkgs.nixlore.dev> <447173.rc3157833879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447173#discussion_r3157865947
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

Arguably the issue I mentioned about the profile going out of sync with the old code isn't a valid issue, since it can't happen as long as `nixos-rebuild` is the only way you add new generations (because in that case the set of generations in the profile can only ever shrink compared to what's on the boot partition, meaning at least one of the entries on the boot partition will point to whatever is left; the issue I described only happens after adding new generations to the profile without `nixos-rebuild`'s behavior of running `stc boot/switch` in all such cases). In that perspective, the new behavior isn't even fixing something else, which makes it just a regression.

We could get it back to how it was before by doing mostly the same code for calculating what *will be* a `GcRoot`, but moving the actual file copying logic to a separate pass after the garbage collection.

What do you all think? Is this a regression that needs fixing?
