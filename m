From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-init: read required data from boot.json
Date: Mon, 26 Jan 2026 10:55:00 +0000
Message-ID: <473273.rc2727162455@nixpkgs.nixlore.dev>
In-Reply-To: <473273.rc2724696158@nixpkgs.nixlore.dev>
References: <473273@nixpkgs.nixlore.dev> <473273.rc2724696158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473273#discussion_r2727162455
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-init/src/find_etc.rs b/pkgs/by-name/ni/nixos-init/src/find_etc.rs
> @@ -12,20 +13,25 @@ use crate::{SYSROOT_PATH, canonicalize_in_chroot, find_toplevel_in_prefix};
> [...]
> -    unix::fs::symlink(etc_basedir, "/etc-basedir").context("Failed to link /etc-basedir")?;
> +        unix::fs::symlink(etc_basedir, "/etc-basedir").context("Failed to link /etc-basedir")?;
> 
> -    Ok(())
> +        Ok(())
> +    } else {
> +        anyhow::bail!(
> +            "nixos-init: find-etc: failed to read the etc_basedir and/or etc_metadata_image from the metadata file, ignoring..."

This was removed because of the changes that you proposed above.
