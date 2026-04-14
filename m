From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] hdf5: enable szip with libaec
Date: Tue, 14 Apr 2026 14:46:04 +0000
Message-ID: <509836.rc3080319059@nixpkgs.nixlore.dev>
In-Reply-To: <509836.rc3080274801@nixpkgs.nixlore.dev>
References: <509836@nixpkgs.nixlore.dev> <509836.rc3080274801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509836#discussion_r3080319059
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/hdf5/default.nix b/pkgs/tools/misc/hdf5/default.nix
> @@ -10,15 +10,13 @@
> [...]
> -  szipSupport ? false,
> -  szip,
> +  szipSupport ? true,
> +  libaec,
>    mpiSupport ? false,
>    mpi,
> -  enableShared ? !stdenv.hostPlatform.isStatic,
> -  enableStatic ? stdenv.hostPlatform.isStatic,

> As I said, I am not sure why this construction exists. However, there are some fringe scenarios where this might be needed (scientific software is unfortunately full of fringe scenarios). In general, I have tried not to change too much on HDF5 since countless packages depend on it unless I am very sure it does not break anything. I suggest we keep it here, since the idea is anyway to replace it with v2.1 at some point in the not too far future.

OK I won't insist on this one.
