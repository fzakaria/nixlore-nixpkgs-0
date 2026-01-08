From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lvm2: fix lvresize with filesystem
Date: Thu, 08 Jan 2026 21:54:59 +0000
Message-ID: <475280.rc2674033138@nixpkgs.nixlore.dev>
In-Reply-To: <475280.patch.a0eed32cb5d8@nixpkgs.nixlore.dev>
References: <475280@nixpkgs.nixlore.dev> <475280.patch.a0eed32cb5d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475280#discussion_r2674033138
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/lvm2/common.nix b/pkgs/os-specific/linux/lvm2/common.nix
> @@ -204,7 +204,7 @@ stdenv.mkDerivation rec {
>        moveToOutput bin/lvmdump $scripts
>        moveToOutput bin/lvm_import_vdo $scripts
>        moveToOutput bin/lvmpersist $scripts
> -      moveToOutput libexec/lvresize_fs_helper $scripts/lib
> +      moveToOutput libexec/lvresize_fs_helper $scripts

If we don't change this we avoid going through staging and can land this much quicker.
