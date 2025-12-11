From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fuse{,3}: fix build for FreeBSD
Date: Thu, 11 Dec 2025 13:28:50 +0000
Message-ID: <469637.rc2610593264@nixpkgs.nixlore.dev>
In-Reply-To: <469637.rc2607388111@nixpkgs.nixlore.dev>
References: <469637@nixpkgs.nixlore.dev> <469637.rc2607388111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469637#discussion_r2610593264
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/fuse/common.nix b/pkgs/os-specific/linux/fuse/common.nix
> @@ -68,13 +70,17 @@ stdenv.mkDerivation rec {
> [...]
>      "out"
>      "dev"
> +  ]
> +  ++ lib.optionals stdenv.hostPlatform.isLinux [
>      "man"
>    ]
> -  ++ lib.optional isFuse3 "udev";
> +  ++ lib.optional (isFuse3 && stdenv.hostPlatform.isLinux) "udev";

Normally the udev rules are just files under linux that are later consumed, not all the time extra deps are required.
