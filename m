From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fuse{,3}: fix build for FreeBSD
Date: Wed, 10 Dec 2025 17:02:43 +0000
Message-ID: <469637.rc2607489168@nixpkgs.nixlore.dev>
In-Reply-To: <469637.rc2607388111@nixpkgs.nixlore.dev>
References: <469637@nixpkgs.nixlore.dev> <469637.rc2607388111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469637#discussion_r2607489168
X-GitHub-Login: rhelmot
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

FreeBSD has a udev compatibility layer. I didn't include it because I didn't see that udev was actually being provided as a dependency here. Should I provide it?
