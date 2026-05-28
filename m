From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] caffe: migrate to by-name, modernize
Date: Thu, 28 May 2026 21:39:41 +0000
Message-ID: <511179.rc3320824330@nixpkgs.nixlore.dev>
In-Reply-To: <511179.patch.d6c28e8e1fca@nixpkgs.nixlore.dev>
References: <511179@nixpkgs.nixlore.dev> <511179.patch.d6c28e8e1fca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511179#discussion_r3320824330
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/caffe/package.nix b/pkgs/by-name/ca/caffe/package.nix
> @@ -9,16 +10,17 @@
>    gflags,
>    glog,
>    hdf5-cpp,
> -  opencv4,
> +  opencv4WithoutCuda,
> +  opencv4 ? opencv4WithoutCuda, # Used only for image loading

I don't think `opencv4 ? opencv4WithoutCuda` would work as intended, as `opencv4` is already a valid attribute?
