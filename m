From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jellyfin-ffmpeg: backport display matrix preservation fix
Date: Thu, 03 Dec 2026 19:48:03 +0000
Message-ID: <597067.rc4790501906@nixpkgs.nixlore.dev>
In-Reply-To: <597067.patch.4da152eb9244@nixpkgs.nixlore.dev>
References: <597067@nixpkgs.nixlore.dev> <597067.patch.4da152eb9244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597067#discussion_r4790501906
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
> +        url = "https://raw.githubusercontent.com/jellyfin/jellyfin-ffmpeg/64bf9db0fcc51454f129eb6f8d817ad43f476695/debian/patches/0107-backport-fixes-to-preserve-display-matrix-in-filter-graph.patch";

```suggestion
        url = "https://github.com/jellyfin/jellyfin-ffmpeg/raw/64bf9db0fcc51454f129eb6f8d817ad43f476695/debian/patches/0107-backport-fixes-to-preserve-display-matrix-in-filter-graph.patch";
```
