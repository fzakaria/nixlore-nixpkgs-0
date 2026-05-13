From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netcdf: enable szip with libaec
Date: Wed, 13 May 2026 09:01:04 +0000
Message-ID: <519654.rc3232855648@nixpkgs.nixlore.dev>
In-Reply-To: <519654.patch.8f53eb0e868b@nixpkgs.nixlore.dev>
References: <519654@nixpkgs.nixlore.dev> <519654.patch.8f53eb0e868b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519654#discussion_r3232855648
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/netcdf/package.nix b/pkgs/by-name/ne/netcdf/package.nix
> @@ -7,8 +7,8 @@
>    bzip2,
>    libzip,
>    zstd,
> -  szipSupport ? false,
> -  szip,
> +  szipSupport ? hdf5.szipSupport,

I checked locally on branch `master`, and if `hdf5.szipSupport` is disabled, netcdf can gain `szipSupport` with libaec, so it makes sense to leave this boolean degree of freedom.
