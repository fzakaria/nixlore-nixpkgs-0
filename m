From: "ruuda" <ruuda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flac: build from tarball; always enable man pages
Date: Wed, 27 Aug 2025 15:27:03 +0000
Message-ID: <437543.rc2304348775@nixpkgs.nixlore.dev>
In-Reply-To: <437543.patch.7cba1337e1f5@nixpkgs.nixlore.dev>
References: <437543@nixpkgs.nixlore.dev> <437543.patch.7cba1337e1f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437543#discussion_r2304348775
X-GitHub-Login: ruuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flac/package.nix b/pkgs/by-name/fl/flac/package.nix
> @@ -10,17 +10,17 @@
> [...]
> -    repo = "flac";
> -    tag = finalAttrs.version;
> -    hash = "sha256-B6XRai5UOAtY/7JXNbI3YuBgazi1Xd2ZOs6vvLq9LIs=";
> +  # Building from tarball instead of GitHub to include pre-built manpages.
> +  # This prevents huge numbers of rebuilds for pandoc / haskell-updates.
> +  # It also enables manpages for platforms where pandoc is not available.
> +  src = fetchzip {
> +    url = "https://ftp.osuosl.org/pub/xiph/releases/flac/flac-${finalAttrs.version}.tar.xz";

If we do switch back to tarballs, please use [the official](https://xiph.org/flac/download.html) `downloads.xiph.org` that we got them from previously.
