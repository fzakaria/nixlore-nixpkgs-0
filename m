From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: fix CMake 4.0 builds
Date: Sun, 12 Oct 2025 11:22:01 +0000
Message-ID: <451118.rc2423625575@nixpkgs.nixlore.dev>
In-Reply-To: <451118.patch.ebb38a0cd3f8@nixpkgs.nixlore.dev>
References: <451118@nixpkgs.nixlore.dev> <451118.patch.ebb38a0cd3f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451118#discussion_r2423625575
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/ceph/default.nix b/pkgs/tools/filesystems/ceph/default.nix
> @@ -386,6 +386,12 @@ rec {
>        # * <https://aur.archlinux.org/cgit/aur.git/commit/?h=ceph&id=8c5cc7d8deec002f7596b6d0860859a0a718f12b>
>        # * <https://github.com/ceph/ceph/pull/60999>
>        ./boost-1.86-PyModule.patch
> +
> +      (fetchpatch2 {
> +        name = "ceph-cmake-4.patch";
> +        url = "https://gitlab.alpinelinux.org/ashpool/aports/-/raw/d22b70eafe33c3daabe4eea6913c5be87d9463ad/community/ceph19/cpp_redis.patch";

Fetching a patch from a foreign package repository that does nothing but replace the `cmake_minimum_required` parameter feels odd.
