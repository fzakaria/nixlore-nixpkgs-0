From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] colmap: 3.9.1 -> 3.12.5-unstable-openimageio, poselib: init at 2.0.5
Date: Tue, 30 Sep 2025 08:42:48 +0000
Message-ID: <438672.rc2390366112@nixpkgs.nixlore.dev>
In-Reply-To: <438672.patch.758b83b18d21@nixpkgs.nixlore.dev>
References: <438672@nixpkgs.nixlore.dev> <438672.patch.758b83b18d21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438672#discussion_r2390366112
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/colmap/package.nix b/pkgs/by-name/co/colmap/package.nix
> @@ -22,71 +25,101 @@
> [...]
> +    gmp
> +    mpfr
> +    lz4
> +    qt5.qtbase
> +  ]
> +  ++ lib.optionals cudaSupport [
> +    cudatoolkit
> +    cudaPackages.cuda_cudart.static

While moving this code and in case you're interested in picking up maintainership of colmap:

- `cudaPackagages.cudatoolkit` is a `symlinkJoin` of a bunch of other things and we try to avoid it
- `lib.getStatic`
