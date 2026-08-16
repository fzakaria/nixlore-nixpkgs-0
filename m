From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Re-enable MODULE_DECOMPRESS and fix out-of-tree module packages
Date: Sun, 16 Aug 2026 22:10:25 +0000
Message-ID: <549751.rc3792939618@nixpkgs.nixlore.dev>
In-Reply-To: <549751.rc3791855189@nixpkgs.nixlore.dev>
References: <549751@nixpkgs.nixlore.dev> <549751.rc3791855189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549751#discussion_r3792939618
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chipsec/package.nix b/pkgs/by-name/ch/chipsec/package.nix
> @@ -59,7 +59,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
>    # Allow the kernel module to be loaded manually
>    + lib.optionalString withDriver ''
>      pushd $out/${python3.pkgs.python.sitePackages}/chipsec/helper/linux/
> -      xz -k chipsec.ko
> +      xz --check=crc32 --lzma2=dict=1MiB -k chipsec.ko

I'm sure that'd be fine most of the time, but might cause some confusion if xz happens to be used for anything other than kernel module compression. It would probably be fine, but definitely not my intention to start compressing non-kernel things differently, since a lot of these out-of-tree modules ship more than just .ko's in their outputs.
