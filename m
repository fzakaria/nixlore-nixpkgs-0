From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] colmap: 3.9.1 -> 3.12.5-unstable-openimageio, poselib: init at 2.0.5
Date: Fri, 03 Oct 2025 20:17:06 +0000
Message-ID: <438672.rc2403250704@nixpkgs.nixlore.dev>
In-Reply-To: <438672.rc2389110528@nixpkgs.nixlore.dev>
References: <438672@nixpkgs.nixlore.dev> <438672.rc2389110528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438672#discussion_r2403250704
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/colmap/package.nix b/pkgs/by-name/co/colmap/package.nix
> @@ -22,71 +25,101 @@
> [...]
> +    rev = "d478af0ce448251b44e6a4525f8bf640f6cdc9e3";
> +    hash = "sha256-UOPm9p5i0+cMmGQYixHDwtxtdM1taHD0QvVyCJPTico=";
>    };
>  
> -  cmakeFlags = lib.optionals cudaSupport [
> -    (lib.cmakeBool "CUDA_ENABLED" true)
> +  # TODO: remove this when OpenImageIO support is in a release
> +  patches = [ ./openimageio.patch ];

The new version of the PR shows these instructions. I verified that they those instructions produce the patch exactly.
