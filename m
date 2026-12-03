From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jellyfin-ffmpeg: backport display matrix preservation fix
Date: Thu, 03 Dec 2026 19:47:17 +0000
Message-ID: <597067.rc4790493243@nixpkgs.nixlore.dev>
In-Reply-To: <597067.patch.4da152eb9244@nixpkgs.nixlore.dev>
References: <597067@nixpkgs.nixlore.dev> <597067.patch.4da152eb9244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597067#discussion_r4790493243
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/je/jellyfin-ffmpeg/package.nix b/pkgs/by-name/je/jellyfin-ffmpeg/package.nix
> @@ -39,6 +40,13 @@ in
>          patch -p1 < debian/patches/$file
>        done
> 
> +      # Backport jellyfin/jellyfin-ffmpeg#806 (merged, not yet released): keep the display matrix
> +      # (rotation) through the filter graph with -noautorotate. Remove on the next version bump.
> +      patch -p1 < ${fetchpatch {

Why not put this in `patches`?
Also, no need for `fetchpatch` here, you can use `fetchurl` (but it doesn't matter).
