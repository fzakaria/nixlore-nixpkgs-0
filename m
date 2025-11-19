From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yt-dlp: 2025.10.22 -> 2025.11.12, add JS runtime
Date: Wed, 19 Nov 2025 13:58:24 +0000
Message-ID: <460892.rc2542129871@nixpkgs.nixlore.dev>
In-Reply-To: <460892.rc2540920758@nixpkgs.nixlore.dev>
References: <460892@nixpkgs.nixlore.dev> <460892.rc2540920758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460892#discussion_r2542129871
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

> That... would function, I guess, for some definition of “function”, but I still can’t really enter a frame of mind where that would be a reasonable position.

This would definitely work for thousands of websites, except the infamous YouTube which I can't even use in my browser because it asks me to login and I don't have an account because it asks me to give it my phone number.

Well, in fact this is not the problem for me. I don't use yt-dlp nor youtube. But it's a dep of many other packages. Though it's usually just an optional dep, it's usually enabled by default. In the past, it's a pretty lightweight python script and I thought it's not a problem. But now it also bundles a whole js runtime with a binary dep. I thought we should re-cosider this problem.
