From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yt-dlp: 2025.10.22 -> 2025.11.12, add JS runtime
Date: Wed, 19 Nov 2025 21:12:57 +0000
Message-ID: <460892.rc2543583349@nixpkgs.nixlore.dev>
In-Reply-To: <460892.rc2540920758@nixpkgs.nixlore.dev>
References: <460892@nixpkgs.nixlore.dev> <460892.rc2540920758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460892#discussion_r2543583349
X-GitHub-Login: SuperSandro2000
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

I find this discussion very tiring. yt-dlp (which even has youtube in its name even though it is not bigger than its original purpose) strongly recommends installing fmmpeg and yt-dlp-ejs by default https://github.com/yt-dlp/yt-dlp#strongly-recommended

We are not going to deviate from that especially as I absolutely have no capacity to keep telling people to use an override to properly use the tool, while I could not explain myself why that is no the default.

> And this also pulls in a binaryNativeCode librusty_v8. 

Interesting. The metadata there is false. I actually allow list every none source build in my config and I have not noticed that. I am going to open a PR for that.

---

Also if deno is such a problem for you, you could override it for the yt-dlp-ejs package with nodejs, bun or quickjs (not packaged I think) but please keep that in your config as that is nothing I can reasonable support.
