From: "skaphi" <skaphi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rtklib-ex: init at 2.5.0
Date: Tue, 19 Aug 2025 09:32:57 +0000
Message-ID: <434823.rc2284692331@nixpkgs.nixlore.dev>
In-Reply-To: <434823.rc2284091076@nixpkgs.nixlore.dev>
References: <434823@nixpkgs.nixlore.dev> <434823.rc2284091076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434823#discussion_r2284692331
X-GitHub-Login: skaphi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rt/rtklib-explorer/package.nix b/pkgs/by-name/rt/rtklib-explorer/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +, nix-update-script
> +, blas
> +, lapack
> +, lib
> +, fetchFromGitHub
> +, qt6
> +}:
> +stdenv.mkDerivation rec {

When I read through https://github.com/NixOS/nixpkgs/issues/315337, it seems like there is no consensus of which method is the best here. My current opinion is that finalAttrs.version is a foot gun, which appears to update the git URL correctly to override the fetched version. But since the hash is not updated by only updating the version, the package will either fail to build due to a hash mismatch or silently use the old version if the user has already fetched the old version.

So my thinking is to keep the rec. But feel free to school me if you have any good arguments in this specific case.
