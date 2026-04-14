From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hdf5_2: init at 2.2.0
Date: Tue, 14 Apr 2026 12:48:31 +0000
Message-ID: <482818.rc3079539539@nixpkgs.nixlore.dev>
In-Reply-To: <482818.rc3078565246@nixpkgs.nixlore.dev>
References: <482818@nixpkgs.nixlore.dev> <482818.rc3078565246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482818#discussion_r3079539539
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hd/hdf5_2/package.nix b/pkgs/by-name/hd/hdf5_2/package.nix
> @@ -0,0 +1,127 @@
> [...]
> +  zlib,
> +  cppSupport ? true,
> +  fortranSupport ? false,
> +  gfortran,
> +  mpiSupport ? false,
> +  mpi,
> +  enableShared ? !stdenv.hostPlatform.isStatic,
> +  enableStatic ? stdenv.hostPlatform.isStatic,

This construct already exists already in the current version (v1.14).
https://github.com/NixOS/nixpkgs/blob/4c1018dae018162ec878d42fec712642d214fdfa/pkgs/tools/misc/hdf5/default.nix#L18

It is unclear to me why it is there, but you can find the same pattern with other libraries (e.g., boost).
