From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yosys: 0.56 -> 0.60
Date: Wed, 17 Dec 2025 08:47:00 +0000
Message-ID: <471062.rc2626123767@nixpkgs.nixlore.dev>
In-Reply-To: <471062.rc2624421124@nixpkgs.nixlore.dev>
References: <471062@nixpkgs.nixlore.dev> <471062.rc2624421124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471062#discussion_r2626123767
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yo/yosys/package.nix b/pkgs/by-name/yo/yosys/package.nix
> @@ -134,17 +135,8 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    # https://github.com/YosysHQ/yosys/pull/5182
> -    (fetchpatch2 {
> -      name = "treat-zero-width-constant-as-zero.patch";
> -      url = "https://github.com/YosysHQ/yosys/commit/478b6a2b3fbab0fd4097b841914cbe8bb9f67268.patch";
> -      hash = "sha256-KeLoZfkXMk2KIPN9XBQdqWqohywQONlWUIvrGwgphKs=";
> -    })
> -    ./plugin-search-dirs.patch
> -    ./fix-clang-build.patch

I removed `fix-clang-build.patch`.
The `plugin-search-dirs.patch` has been superseeded by v0.60: Instead of `NIX_YOSYS_PLUGIN_DIRS` it uses `YOSYS_PLUGIN_PATH`, uses std::filesystem instead of stringstream, changes the search order and adds python support. I think this patch can be dropped.
