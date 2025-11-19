From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yt-dlp: 2025.10.22 -> 2025.11.12, add JS runtime
Date: Wed, 19 Nov 2025 07:53:47 +0000
Message-ID: <460892.rc2540920758@nixpkgs.nixlore.dev>
In-Reply-To: <460892.patch.9937d9102c46@nixpkgs.nixlore.dev>
References: <460892@nixpkgs.nixlore.dev> <460892.patch.9937d9102c46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460892#discussion_r2540920758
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

yt-dlp supports [thousands of sites](https://github.com/yt-dlp/yt-dlp/blob/master/supportedsites.md) and this is enabled by default only to support YouTube. And this also pulls in a binaryNativeCode librusty_v8. I thought we should disable this by default.
