From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-init: read required data from boot.json
Date: Sat, 24 Jan 2026 23:18:41 +0000
Message-ID: <473273.rc2724696158@nixpkgs.nixlore.dev>
In-Reply-To: <473273.patch.b5bb5d22da42@nixpkgs.nixlore.dev>
References: <473273@nixpkgs.nixlore.dev> <473273.patch.b5bb5d22da42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473273#discussion_r2724696158
X-GitHub-Login: nikstur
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

This info is already added by systemd. This would be duplicated in actual logs. That's why we do it nowhere else. But see the comment above for how I think we should structure this function.

```suggestion
            "Failed to read the etc_basedir and/or etc_metadata_image from the metadata file, ignoring..."
```
