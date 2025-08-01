From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] systemd: remove bash
Date: Fri, 01 Aug 2025 10:59:14 +0000
Message-ID: <429972.rc2247691146@nixpkgs.nixlore.dev>
In-Reply-To: <429972.patch.8c8d4b0eea46@nixpkgs.nixlore.dev>
References: <429972@nixpkgs.nixlore.dev> <429972.patch.8c8d4b0eea46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429972#discussion_r2247691146
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/lvm2/common.nix b/pkgs/os-specific/linux/lvm2/common.nix
> @@ -177,10 +181,16 @@ stdenv.mkDerivation rec {
> [...]
>      "bin"
>      "lib"
> +    "scripts"
>    ];
>  
>    postInstall = lib.optionalString (enableCmdlib != true) ''
>      moveToOutput lib/libdevmapper.so $lib
> +    moveToOutput libexec/lvresize_fs_helper $scripts/lib

The only consumer of an lvm with `enableCmdlib = true` is `lvm2_dmeventd` (and `lvm2_vdo`).

I assume you ran things like `nixos/tests/lvm2/vdo.nix` to ensure it still works?

cc @ajs124 on the LVM stuff
