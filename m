From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flann: fix build with cmake4, modernize; dartsim: fix build on darwin
Date: Fri, 07 Nov 2025 05:24:45 +0000
Message-ID: <458755.rc2501727478@nixpkgs.nixlore.dev>
In-Reply-To: <458755.rc2501431772@nixpkgs.nixlore.dev>
References: <458755@nixpkgs.nixlore.dev> <458755.rc2501431772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458755#discussion_r2501727478
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flann/package.nix b/pkgs/by-name/fl/flann/package.nix
> @@ -11,45 +11,55 @@
> [...]
>      (fetchpatch {
>        url = "https://salsa.debian.org/science-team/flann/-/raw/debian/1.9.1+dfsg-9/debian/patches/0003-Use-system-version-of-liblz4.patch";
> -      sha256 = "xi+GyFn9PEjLgbJeAIEmsbp7ut9G9KIBkVulyT3nfsg=";
> +      hash = "sha256-xi+GyFn9PEjLgbJeAIEmsbp7ut9G9KIBkVulyT3nfsg=";
>      })
>      # Fix LZ4 string separator issue, see: https://github.com/flann-lib/flann/pull/480
>      (fetchpatch {
> -      url = "https://github.com/flann-lib/flann/commit/25eb56ec78472bd419a121c6905095a793cf8992.patch";

I've been using `full_index=1` since it was encouraged in https://github.com/NixOS/nixpkgs/issues/445447, but from what I was told by a committer in a previous discussion regarding its usage "it doesn't matter much for fetchpatch, but it doesn't hurt" so I kept using it in the hundreds of patches I applied. I'm fine either way, so if you prefer we remove it just let me know.
