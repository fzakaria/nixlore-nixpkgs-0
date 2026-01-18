From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vpp: fix build with GCC 15
Date: Sun, 18 Jan 2026 04:08:41 +0000
Message-ID: <479794.rc2702079212@nixpkgs.nixlore.dev>
In-Reply-To: <479794.rc2702036633@nixpkgs.nixlore.dev>
References: <479794@nixpkgs.nixlore.dev> <479794.rc2702036633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479794#discussion_r2702079212
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vp/vpp/package.nix b/pkgs/by-name/vp/vpp/package.nix
> @@ -78,7 +78,7 @@ stdenv.mkDerivation (finalAttrs: {
>    sourceRoot = "${finalAttrs.src.name}/src";
>  
>    enableParallelBuilding = true;
> -  env.NIX_CFLAGS_COMPILE = "-Wno-error -Wno-array-bounds -Wno-maybe-uninitialized";
> +  env.NIX_CFLAGS_COMPILE = "-Wno-error -Wno-array-bounds -Wno-maybe-uninitialized -Wno-incompatible-pointer-types";

Just tried building it from latest master without the flag and it worked fine, so I think all the errors have already been fixed by upstream. A lot of separate patches would be needed to backport everything (tracked down [this](https://git.fd.io/vpp/commit/?id=7575f2b03a229b7c0ee60a284c9d9e100f6121f5) and possibly [this](https://git.fd.io/vpp/commit/?id=b8e129314aaf43a40e9bf15947578181cc53d675) before giving up, but there are a lot more), so I think it's best to just add the flag for now.

Also added a comment, I'll remove the flag when updating to the next release.
