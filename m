From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grub2: Fix wrong freetype getting linked in cross
Date: Sun, 15 Feb 2026 10:54:37 +0000
Message-ID: <490128.c3904212568@nixpkgs.nixlore.dev>
In-Reply-To: <490128@nixpkgs.nixlore.dev>
References: <490128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490128#issuecomment-3904212568
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, should be fixed now:

```
checking for freetype2... yes
checking for ft2build.h... yes
checking whether byte ordering is bigendian... no
checking for freetype2... yes
checking for ft2build.h... yes
[...]
Build-time grub-mkfont: Yes
With unifont from /nix/store/ggkdqg1333pvvbf1ivik789jvb3v8rkx-unifont-powerpc64-unknown-linux-gnuabielfv1-16.0.03/share/fonts/unifont.pcf.gz
[...]
gcc -o build-grub-mkfont -I./include -std=gnu99 -fno-common  -DGRUB_FILE=\"util/grub-mkfont.c\" -I. -I. -I. -I. -I./include -I./include -I./grub-core/lib/libgcrypt-grub/src/  -DGRUB_MKFONT=1 -DGRUB_BUILD=1 -DGRUB_UTIL=1 -DGRUB_BUILD_PROGRAM_NAME=\"build-grub-mkfont\" util/grub-mkfont.c grub-core/unidata.c grub-core/kern/emu/misc.c util/misc.c -I/nix/store/d4i1vzn8wsna9rjcc2h55qcsnd8mg815-freetype-2.13.3-dev/include/freetype2 -L/nix/store/mjj7524kagv013g0kh0wbw0da62yfr1i-freetype-2.13.3/lib -lfreetype
[...]
./build-grub-mkfont -o unicode.pf2 /nix/store/ggkdqg1333pvvbf1ivik789jvb3v8rkx-unifont-powerpc64-unknown-linux-gnuabielfv1-16.0.03/share/fonts/unifont.pcf.gz || (rm -f unicode.pf2; exit 1)
```

Thanks for noticing @uninsane!
