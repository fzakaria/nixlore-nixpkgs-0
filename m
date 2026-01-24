From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-init: read required data from boot.json
Date: Sat, 24 Jan 2026 22:39:31 +0000
Message-ID: <473273.rc2724675766@nixpkgs.nixlore.dev>
In-Reply-To: <473273.patch.b5bb5d22da42@nixpkgs.nixlore.dev>
References: <473273@nixpkgs.nixlore.dev> <473273.patch.b5bb5d22da42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473273#discussion_r2724675766
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-init/src/find_etc.rs b/pkgs/by-name/ni/nixos-init/src/find_etc.rs
> @@ -12,20 +13,25 @@ use crate::{SYSROOT_PATH, canonicalize_in_chroot, find_toplevel_in_prefix};
> [...]
>      let toplevel = find_toplevel_in_prefix(SYSROOT_PATH)?;
> +    let config = Config::from_toplevel(&toplevel, SYSROOT_PATH)?;
> 
> -    let etc_metadata_image = Path::new(SYSROOT_PATH).join(
> -        canonicalize_in_chroot(SYSROOT_PATH, &toplevel.join("etc-metadata-image"))?
> -            .strip_prefix("/")?,
> -    );
> +    if let (Some(basedir), Some(metadata_image)) = (config.etc_basedir, config.etc_metadata_image) {

nit: I just realited this can be vastly simplified by unwrapping the values immediately via `.context()` and dropping the if clause entirely:

```suggestion
    let basedir = config
        .etc_basedir
        .context("Failed to read etc_basedir from bootspec")?;
    let metadata_image = config
        .etc_metadata_image
        .context("Failed to read etc_metadata_image from nixos bootspec")?;
```
