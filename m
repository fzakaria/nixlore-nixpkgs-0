From: "Gskartwii" <Gskartwii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minimal-bootstrap: Prepare late-stage packages for cross-compilation
Date: Sun, 31 May 2026 13:35:57 +0000
Message-ID: <507836.rc3330289890@nixpkgs.nixlore.dev>
In-Reply-To: <507836.rc3330124181@nixpkgs.nixlore.dev>
References: <507836@nixpkgs.nixlore.dev> <507836.rc3330124181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507836#discussion_r3330289890
X-GitHub-Login: Gskartwii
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

Ah good point, the guarding of `CFLAGS=-static` is premature. This should only be introduced in a later patch, once we have the work in place to link this package with `glibc`.
