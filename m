From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yt-dlp: 2025.10.22 -> 2025.11.12, add JS runtime
Date: Wed, 19 Nov 2025 11:48:51 +0000
Message-ID: <460892.rc2541670675@nixpkgs.nixlore.dev>
In-Reply-To: <460892.rc2540920758@nixpkgs.nixlore.dev>
References: <460892@nixpkgs.nixlore.dev> <460892.rc2540920758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460892#discussion_r2541670675
X-GitHub-Login: linsui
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

> Arch Linux's optional dependencies are not clearly cut, because ffmpeg is marked as "otional" as well, even though it is rather essential for a lot of extractors and media processing tasks.

I thought ffmpeg is a very different case here. Though it's also an optional dep, it's widely used and is very likely been installed already. And it's fully built from source, contrary to deno.

> This would mean adding deno in this situation is strictly a positive effect, and you should probably disable youtubeSupport if you don't need that.

I disabled it, but what we are discussing here is if we should enable it **by default**. I'm not sure what you mean by "strictly a positive effect". It seems all optional deps are "strictly a positive effect" for you.

For direct users of yt-dlp maybe youtube support is more important but this option does affect many other users who do not use youtube at all.
