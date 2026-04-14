From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] hdf5: enable szip with libaec
Date: Tue, 14 Apr 2026 12:44:25 +0000
Message-ID: <509836.rc3079516094@nixpkgs.nixlore.dev>
In-Reply-To: <509836.patch.96e0d84b53f9@nixpkgs.nixlore.dev>
References: <509836@nixpkgs.nixlore.dev> <509836.patch.96e0d84b53f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509836#discussion_r3079516094
X-GitHub-Login: markuskowa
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

This is not a good idea for v1.14. I think the reason it is disabled by default here is that the szip has an unfree license. In v2.1 this is not a problem anymore since it uses libaec, which has a free license.
Maybe libaec works as substitute here too?
