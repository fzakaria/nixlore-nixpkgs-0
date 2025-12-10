From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fuse{,3}: fix build for FreeBSD
Date: Wed, 10 Dec 2025 16:34:50 +0000
Message-ID: <469637.rc2607388111@nixpkgs.nixlore.dev>
In-Reply-To: <469637.patch.afa857ca5cc1@nixpkgs.nixlore.dev>
References: <469637@nixpkgs.nixlore.dev> <469637.patch.afa857ca5cc1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469637#discussion_r2607388111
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

Same as below: maybe we should use availableOn udev?
