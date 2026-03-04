From: "Gskartwii" <Gskartwii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] minimal-bootstrap: Minor improvements
Date: Wed, 04 Mar 2026 17:10:38 +0000
Message-ID: <496543.rc2885020587@nixpkgs.nixlore.dev>
In-Reply-To: <496543.rc2884983811@nixpkgs.nixlore.dev>
References: <496543@nixpkgs.nixlore.dev> <496543.rc2884983811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496543#discussion_r2885020587
X-GitHub-Login: Gskartwii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/minimal-bootstrap/musl/static.nix b/pkgs/os-specific/linux/minimal-bootstrap/musl/static.nix
> @@ -90,4 +92,5 @@ bash.runCommand "${pname}-${version}"
>      sed -i 's|/bin/sh|${lib.getExe bash}|' $out/bin/*
>      ln -s ../lib/libc.so $out/bin/ldd
>      ln -s $(ls -d ${linux-headers}/include/* | grep -v scsi\$) $out/include/
> +    find $out/{bin,lib} -type f -exec strip --strip-unneeded {} + || true

I remember that this was significant for at least glibc in the other PR. I will have to confirm whether it's significant for these two packages.
