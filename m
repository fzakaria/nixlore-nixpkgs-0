From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/etc-overlay: implement the (re)mount logic in rust in nixos-init and improve mutable state behaviour
Date: Tue, 21 Jul 2026 21:34:52 +0000
Message-ID: <533343.rc3625860687@nixpkgs.nixlore.dev>
In-Reply-To: <533343.rc3605681250@nixpkgs.nixlore.dev>
References: <533343@nixpkgs.nixlore.dev> <533343.rc3605681250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533343#discussion_r3625860687
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-init/src/etc_overlay.rs b/pkgs/by-name/ni/nixos-init/src/etc_overlay.rs
> @@ -1,126 +1,620 @@
> [...]
> +
> +    let ovl = build_overlay(meta.as_fd(), layout, mount_rw.as_ref())?;
> +    drop(meta);
> +
> +    if live {
> +        transfer_submounts(&mounts, &layout.etc, ovl.as_fd(), layout.rw.is_some())?;
> +
> +        let etc_fd = open_tree(CWD, layout.etc.as_str(), OpenTreeFlags::empty())

Done, thanks!
