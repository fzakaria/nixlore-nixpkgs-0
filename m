From: "cesarandreu" <cesarandreu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yacreader: use libarchive decompression backend for RAR5 support
Date: Wed, 01 Jul 2026 15:39:26 +0000
Message-ID: <532829.rc3507256000@nixpkgs.nixlore.dev>
In-Reply-To: <532829.rc3473197198@nixpkgs.nixlore.dev>
References: <532829@nixpkgs.nixlore.dev> <532829.rc3473197198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532829#discussion_r3507256000
X-GitHub-Login: cesarandreu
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

Thanks for the correction, I've updated the comment.
I've kept libarchive though. In my discussion with Claude it found that:

> 7zip route to RAR5 would make yacreader unfree and needs an extra runtime plugin, whereas libarchive reads RAR5 under a free license using a lib already in core.
