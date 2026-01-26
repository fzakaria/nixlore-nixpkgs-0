From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-init: read required data from boot.json
Date: Mon, 26 Jan 2026 10:55:30 +0000
Message-ID: <473273.rc2727163813@nixpkgs.nixlore.dev>
In-Reply-To: <473273.rc2724675766@nixpkgs.nixlore.dev>
References: <473273@nixpkgs.nixlore.dev> <473273.rc2724675766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473273#discussion_r2727163813
X-GitHub-Login: r-vdp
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

That's nice, done!
