From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pkgs/ceph: move to by-name
Date: Fri, 24 Oct 2025 12:10:37 +0000
Message-ID: <455186.rc2460110281@nixpkgs.nixlore.dev>
In-Reply-To: <455186.patch.72ccd1e2cbb5@nixpkgs.nixlore.dev>
References: <455186@nixpkgs.nixlore.dev> <455186.patch.72ccd1e2cbb5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455186#discussion_r2460110281
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2346,25 +2346,7 @@ with pkgs;
> [...]
> -      # Ceph does not currently build with `fmt_11`; see https://github.com/NixOS/nixpkgs/issues/281027#issuecomment-1899128557
> -      # If we want to switch for that before upstream fixes it, use this patch:
> -      # https://github.com/NixOS/nixpkgs/pull/281858#issuecomment-1899648638
> -      fmt = fmt_9;
> -
> -      # Remove once Ceph supports arrow-cpp >= 20, see:
> -      # * https://tracker.ceph.com/issues/71269
> -      # * https://github.com/NixOS/nixpkgs/issues/406306

I think we should keep the above comments in `pkgs/by-name/ce/ceph/package.nix`, because then it's 1 step less for other contributors to check whether upstream already fixed it.

(I noticed one of them is also referred to in `arrow-cpp-19.nix`, but being able to browse directly to the locations where we found those problems reduces other contributors' churn.)
