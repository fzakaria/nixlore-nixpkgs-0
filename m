From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] canokey-qemu: 0-unstable-2023-06-06 -> 0-unstable-2026-03-24, unbreak
Date: Sun, 29 Mar 2026 23:04:00 +0000
Message-ID: <504226.rc3006901944@nixpkgs.nixlore.dev>
In-Reply-To: <504226.rc3005437027@nixpkgs.nixlore.dev>
References: <504226@nixpkgs.nixlore.dev> <504226.rc3005437027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504226#discussion_r3006901944
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qe/qemu/package.nix b/pkgs/by-name/qe/qemu/package.nix
> @@ -90,7 +90,7 @@
>    liburing,
>    fuseSupport ? stdenv.hostPlatform.isLinux && !minimal,
>    fuse3,
> -  canokeySupport ? false,
> +  canokeySupport ? true,

I wouldn't be worried about the vendored mbedtls because:
- the vendored mbedtls is dead code if -device canokey is not passed to to qemu
- upstream explicitly says -device canokey is not fit for security only for testing (hence my addition of longDescription)
