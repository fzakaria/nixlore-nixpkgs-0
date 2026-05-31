From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minimal-bootstrap: Prepare late-stage packages for cross-compilation
Date: Sun, 31 May 2026 11:19:54 +0000
Message-ID: <507836.rc3330124181@nixpkgs.nixlore.dev>
In-Reply-To: <507836.patch.745f12467cb3@nixpkgs.nixlore.dev>
References: <507836@nixpkgs.nixlore.dev> <507836.patch.745f12467cb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507836#discussion_r3330124181
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/minimal-bootstrap/gzip/static.nix b/pkgs/os-specific/linux/minimal-bootstrap/gzip/static.nix
> @@ -68,9 +67,7 @@ bash.runCommand "${pname}-${version}"
>        --prefix=$out \
>        --build=${buildPlatform.config} \
>        --host=${hostPlatform.config} \
> -      --disable-dependency-tracking \
> -      CC=musl-gcc \
> -      CFLAGS=-static
> +      --disable-dependency-tracking ${lib.optionalString hostPlatform.isMusl "CFLAGS=-static"}

Why is this one binary different from all the others? In all others we build a non-static binary with the libc on the rpath, but here we build a static binary still when using musl?
