From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yacreader: use libarchive decompression backend for RAR5 support
Date: Thu, 25 Jun 2026 09:11:09 +0000
Message-ID: <532829.rc3473197198@nixpkgs.nixlore.dev>
In-Reply-To: <532829.patch.346287841365@nixpkgs.nixlore.dev>
References: <532829@nixpkgs.nixlore.dev> <532829.patch.346287841365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532829#discussion_r3473197198
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yacreader/package.nix b/pkgs/by-name/ya/yacreader/package.nix
> @@ -19,6 +20,11 @@
>  }:
>  let
>    qtPackages = qt6Packages;
> +
> +  # libarchive supports RAR5 but is Linux-only upstream; unarr stays for Darwin.
> +  # (7zip is not an option here: its backend FetchContent-downloads sources at
> +  #  configure time, which the build sandbox disallows.)

If you grep around the source code you will find examples where we just download the content and place it in the expected directory or the cmake file is patched to use it from a directory, it is not impossible.
