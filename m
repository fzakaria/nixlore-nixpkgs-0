From: "mBornand" <mBornand@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fwts: 25.09.00 -> 26.07.00, remove kernel module, remove pcre
Date: Mon, 18 May 2026 17:02:14 +0000
Message-ID: <505060.rc3260661146@nixpkgs.nixlore.dev>
In-Reply-To: <505060.rc3259400624@nixpkgs.nixlore.dev>
References: <505060@nixpkgs.nixlore.dev> <505060.rc3259400624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505060#discussion_r3260661146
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

No, at least I don't know how. We are replacing in a multi line statement that looks like
```
libfwts_la_LIBADD = 				\
	-lm -lpthread -lbsd				\
	@GIO_LIBS@					\
	@GLIB_LIBS@

```
https://github.com/fwts/fwts/blob/3e05ba9c2640a85cac1f408a423d25e712677fa1/src/lib/src/Makefile.am#L33
