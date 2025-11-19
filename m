From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yt-dlp: 2025.10.22 -> 2025.11.12, add JS runtime
Date: Wed, 19 Nov 2025 12:33:30 +0000
Message-ID: <460892.rc2541820343@nixpkgs.nixlore.dev>
In-Reply-To: <460892.rc2540920758@nixpkgs.nixlore.dev>
References: <460892@nixpkgs.nixlore.dev> <460892.rc2540920758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460892#discussion_r2541820343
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

> I meant that celluloid has the youtubeSupport option. And if it is enabled, it only makes sense that it has a version of yt-dlp with everything needed to support YouTube, including a JS runtime. Disabling the JS support on yt-dlp by default would break this way of configuring/using celluloid, and I guess the majority of packages depending on yt-dlp are similar (when enabling/supporting yt-dlp, they also support YouTube in some capacity). Specifically this situation with celluloid is what I meant with "strictly a positive effect."
That you clean up the case when youtubeSupport is disabled to not include yt-dlp and JS, and potentially disable yoututbeSupport by default in celluloid is a good thing. But that doesn't affect yt-dlp directly.

I would rather name this option as onlineVideoSupport since it enables the support for thousands of video services including youtube. We don't need to use Google's brand here. :)

> I see your point. I'm still erring on the side to enable it by default and handle packages without a need for YouTube/JS by changing their version of yt-dlp (or completely removing it/replacing it with yt-dlp-light depending on package).

Sounds good to me. :)

> According to statista, YouTube accounts for 73.51% of global desktop traffic in the "TV, movies, and streaming websites" category.

Wow. Then we'd better not contribute to it. :))
