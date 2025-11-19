From: "alexshpilkin" <alexshpilkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yt-dlp: 2025.10.22 -> 2025.11.12, add JS runtime
Date: Wed, 19 Nov 2025 13:34:36 +0000
Message-ID: <460892.rc2542036312@nixpkgs.nixlore.dev>
In-Reply-To: <460892.rc2540920758@nixpkgs.nixlore.dev>
References: <460892@nixpkgs.nixlore.dev> <460892.rc2540920758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460892#discussion_r2542036312
X-GitHub-Login: alexshpilkin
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

@linsui Do I understand correctly that you’re advocating for Nixpkgs shipping yt-dlp *without YouTube support*? That... would function, I guess, for some definition of “function”, but I still can’t really enter a frame of mind where that would be a reasonable position. Users here have [advocated](https://github.com/NixOS/nixpkgs/issues/455290#issuecomment-3496658116) (incorrectly, to be clear) for marking yt-dlp as broken when YouTube downloads stopped working; and as for your point regarding Arch, the [folklore there](https://bbs.archlinux.org/viewtopic.php?id=310152) has for a while been to use `yt-dlp --remote-components ejs:github`, i.e. “please bypass my distro and download this prebuilt binary for me”, which is strictly worse than the situation we have.

Again, I just don’t see how shipping the foremost YouTube downloader without support for downloading from YouTube is neither immediately a revert nor a forum storm, a flurry mocking comments on discussion sites, and then a revert. Of course, I don’t have the usage stats to conclusively prove or disprove that, and neither does anybody else, but at least your Arch point does not really prove what you want it to, as far as I can see. With all the fondness I have in my heart for Debian, let’s not be Debian.
