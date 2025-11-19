From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yt-dlp: 2025.10.22 -> 2025.11.12, add JS runtime
Date: Wed, 19 Nov 2025 12:08:16 +0000
Message-ID: <460892.rc2541734805@nixpkgs.nixlore.dev>
In-Reply-To: <460892.rc2540920758@nixpkgs.nixlore.dev>
References: <460892@nixpkgs.nixlore.dev> <460892.rc2540920758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460892#discussion_r2541734805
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

> I thought ffmpeg is a very different case here.

From the package management view, they are treated exactly the same, even though I'd argue ffmpeg should almost always be installed by default. But Arch has no way to differentiate "strongly recommended dependency" and "suggested dependency" like Debian/Ubuntu do, so deno being a "optional" dependency is a technical necessity the same way ffmpeg is a optional dependency. This doesn't say us how "relevant" Arch developers see deno as dependency. That's all.

> adding deno in this situation is strictly a positive effect

I meant that celluloid has the `youtubeSupport` option. And if it is enabled, it only makes sense that it has a version of yt-dlp with everything needed to support YouTube, including a JS runtime. Disabling the JS support on yt-dlp by default would break this way of configuring/using celluloid, and I guess the majority of packages depending on yt-dlp are similar (when enabling/supporting yt-dlp, they also support YouTube in some capacity). Specifically this situation with celluloid is what I meant with "strictly a positive effect."
That you clean up the case when `youtubeSupport` is disabled to not include yt-dlp and JS, and potentially disable `yoututbeSupport` by default in celluloid is a good thing. But that doesn't affect yt-dlp directly.

> It seems all optional deps are "strictly a positive effect" for you.

Definitely not. I hope the above answer explains that sufficiently.

> For direct users of yt-dlp maybe youtube support is more important but this option does affect many other users who do not use youtube at all.

I see your point. I'm still erring on the side to enable it by default and handle packages without a need for YouTube/JS by changing their version of yt-dlp (or completely removing it/replacing it with yt-dlp-light depending on package).
Please come forward with other affected packages. The celluloid case is already addressed in https://github.com/NixOS/nixpkgs/pull/463121 (which was arguably broken before this change by unconditionally depending on mpv and therefore on yt-dlp even if `supportYoutube` was false, it only became apparent now).
