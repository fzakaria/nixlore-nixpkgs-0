From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Re-enable MODULE_DECOMPRESS and fix out-of-tree module packages
Date: Sun, 16 Aug 2026 13:29:28 +0000
Message-ID: <549751.rc3791855189@nixpkgs.nixlore.dev>
In-Reply-To: <549751@nixpkgs.nixlore.dev>
References: <549751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549751#discussion_r3791855189
X-GitHub-Login: K900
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

Actually, XZ_OPT is a thing that xz respects, so maybe the kernel hooks should just set that and then we will not have this problem unless the user goes out of their way to footgun themselves.
