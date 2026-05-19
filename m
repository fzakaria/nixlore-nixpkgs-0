From: "mBornand" <mBornand@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fwts: 25.09.00 -> 26.07.00, remove kernel module, remove pcre
Date: Tue, 19 May 2026 19:36:20 +0000
Message-ID: <505060.rc3269095277@nixpkgs.nixlore.dev>
In-Reply-To: <505060.rc3259400624@nixpkgs.nixlore.dev>
References: <505060@nixpkgs.nixlore.dev> <505060.rc3259400624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505060#discussion_r3269095277
X-GitHub-Login: mBornand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/fwts/default.nix b/pkgs/os-specific/linux/fwts/default.nix
> @@ -55,6 +57,9 @@ stdenv.mkDerivation (finalAttrs: {
>      substituteInPlace src/lib/src/fwts_devicetree.c \
>                        src/devicetree/dt_base/dt_base.c \
>        --replace-fail "dtc -I" "${dtc}/bin/dtc -I"
> +
> +    substituteInPlace src/lib/src/Makefile.am \
> +      --replace-fail "libfwts_la_LIBADD =" "libfwts_la_LIBADD = -lz"

This is what I got with a bisect [bisect-fwts.log](https://github.com/user-attachments/files/28028676/bisect-fwts.log)

I am not entirely sure why it broke fwts, but since fwts is using zlib directly, it should have the flags here. For why it did work before and upstream, maybe there was a library reexporting zlib or something similar.

But we are clearly not the only once having issues with this: https://github.com/openbmc/openbmc/blob/7afa8803b803635f8eb6411e7e6ca63703b9d62e/upstream-layers/meta-openembedded/meta-oe/recipes-test/fwts/fwts/0001-Makefile.am-Add-missing-link-with-zlib.patch
