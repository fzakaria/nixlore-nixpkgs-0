From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] hdf5: enable szip with libaec
Date: Tue, 14 Apr 2026 13:13:06 +0000
Message-ID: <509836.rc3079686394@nixpkgs.nixlore.dev>
In-Reply-To: <509836.rc3079516094@nixpkgs.nixlore.dev>
References: <509836@nixpkgs.nixlore.dev> <509836.rc3079516094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509836#discussion_r3079686394
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/hdf5/default.nix b/pkgs/tools/misc/hdf5/default.nix
> @@ -10,7 +10,7 @@
>    fortran,
>    zlibSupport ? true,
>    zlib,
> -  szipSupport ? false,
> +  szipSupport ? true,

> This is not a good idea for v1.14. I think the reason it is disabled by default here is that the szip has an unfree license.

Oh I see now! 

> In v2.1 this is not a problem anymore since it uses libaec, which has a free license. Maybe libaec works as substitute here too?

I haven't seen any difference in the build log with szip enabled or disabled, or with `libaec` replacing it, or without both `szip` and `libaec` excluded from `buildInputs`. This is partially because the `HDF5_ENABLE_SZIP_SUPPORT` cmake flag defaults to ON by default!

https://github.com/HDFGroup/hdf5/blob/hdf5_1.14.6/CMakeLists.txt#L918

(This is not the case for `hdf5_2`, [see this](https://github.com/HDFGroup/hdf5/blob/hdf5_2.1.0/CMakeBuildOptions.cmake#L53)). What do you think we should do? Maybe transition all flags to `lib.cmakeBool`? I'm still not sure though that we have any control over the inclusion of szip capabilities.
