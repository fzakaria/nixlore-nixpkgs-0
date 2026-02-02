From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audacity: move override into package.nix
Date: Mon, 02 Feb 2026 01:06:22 +0000
Message-ID: <485693.rc2752206306@nixpkgs.nixlore.dev>
In-Reply-To: <485693.patch.a7ad48d91a50@nixpkgs.nixlore.dev>
References: <485693@nixpkgs.nixlore.dev> <485693.patch.a7ad48d91a50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485693#discussion_r2752206306
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/audacity/package.nix b/pkgs/by-name/au/audacity/package.nix
> @@ -31,7 +31,8 @@
>    libid3tag,
>    libopus,
>    libuuid,
> -  ffmpeg,
> +  ffmpeg_7,
> +  ffmpeg' ? ffmpeg_7,

I think inlining is better here, or if the `all-packages.nix` override was added to not change instances of `ffmpeg`, then a `let ffmpeg = ffmpeg_7; in` is probably better.
```suggestion
  ffmpeg_7,
```
