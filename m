From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yt-dlp: 2025.10.22 -> 2025.11.12, add JS runtime
Date: Wed, 19 Nov 2025 09:08:46 +0000
Message-ID: <460892.rc2541148617@nixpkgs.nixlore.dev>
In-Reply-To: <460892.rc2540920758@nixpkgs.nixlore.dev>
References: <460892@nixpkgs.nixlore.dev> <460892.rc2540920758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460892#discussion_r2541148617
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

FWIW, Alpine Linux of all distros added [nodejs](https://gitlab.alpinelinux.org/alpine/aports/-/blob/master/community/yt-dlp/APKBUILD#L19) (instead of deno) as required dependency of yt-dlp.
Arch Linux has yt-dlp-ejs and therefore deno, as optional dependency, similar to ffmpeg.
Debian and Ubuntu testing only add deno et al. as suggested dependency (and I see no relation to yt-dlp-ejs).

I fully agree with @Pandapip1 that users expect YouTube to just work if they use yt-dlp from Nix. Other people can get yt-dlp-light or selectively disable javascriptSupport.
The usage of an external JavaScript runtime will perspectively be used by more and more extractors (upstream's opinion).
