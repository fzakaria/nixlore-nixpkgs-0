From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yt-dlp: 2025.10.22 -> 2025.11.12, add JS runtime
Date: Wed, 19 Nov 2025 11:17:41 +0000
Message-ID: <460892.rc2541569790@nixpkgs.nixlore.dev>
In-Reply-To: <460892.rc2540920758@nixpkgs.nixlore.dev>
References: <460892@nixpkgs.nixlore.dev> <460892.rc2540920758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460892#discussion_r2541569790
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yt/yt-dlp/package.nix b/pkgs/by-name/yt/yt-dlp/package.nix
> @@ -1,14 +1,16 @@
> [...]
> -  atomicparsley,
> -  pandoc,
>    installShellFiles,
> +  pandoc,
> +  rtmpdump,
>    atomicparsleySupport ? true,
>    ffmpegSupport ? true,
> +  javascriptSupport ? true,

@linsui Don't just pick favorable points. AFAICS, Alpine people always get nodejs with yt-dlp.
Arch Linux's optional dependencies are not clearly cut, because ffmpeg is marked as "otional" as well, even though it is rather essential for a lot of extractors and media processing tasks.
Yes, Debian and Ubuntu "suggested" packages (compared to "recommended") are not installed by default. Keep in mind they also lack a yt-dlp-ejs package AFAICS.

Edit: celluloid is discussed in https://github.com/NixOS/nixpkgs/pull/463121.
Thanks for mentioning celluloid. I just looked – it has a [`youtubeSupport` parameter](https://github.com/NixOS/nixpkgs/blob/nixos-25.05/pkgs/by-name/ce/celluloid/package.nix#L20) that controls whether yt-dlp is made available (introduced in f181a5dec76c). This sounds to me like celluloid allows playing YouTube videos, similar to mpv (with which I'm familiar). This would mean adding deno in this situation is strictly a positive effect, and you should probably disable `youtubeSupport` if you don't need that.
