From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] systemd: remove bash
Date: Tue, 05 Aug 2025 11:22:35 +0000
Message-ID: <429972.rc2254041435@nixpkgs.nixlore.dev>
In-Reply-To: <429972.rc2247691146@nixpkgs.nixlore.dev>
References: <429972@nixpkgs.nixlore.dev> <429972.rc2247691146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429972#discussion_r2254041435
X-GitHub-Login: nikstur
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

Thanks for the pointer, this helped me identify a bug in the package definition!
