From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linuxPackages.zfs_2_3 (staging-next)
Date: Wed, 20 Aug 2025 21:25:10 +0000
Message-ID: <435293.c3208132256@nixpkgs.nixlore.dev>
In-Reply-To: <435293@nixpkgs.nixlore.dev>
References: <435293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/435293#issuecomment-3208132256
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you know which option? I am not very familiar with autoconf or the zfs build system setup, so i am not sure where to look tbh.

I did some random try and error stuff, so not sure if helpful for people knowing actually what to do.

[Prior the current staging-next](https://cache.nixos.org/log/hn1zs6fh9s77fyarba5prfjnxnibbjm4-zfs-kernel-2.3.3-6.12.42.drv) we passed the following arguments to configure:

```
configure flags: --disable-static --disable-dependency-tracking --prefix=/nix/store/qnvr8v9pq6ak7y7rv2axk51fh6ip7qpg-zfs-kernel-2.3.3-6.12.42 --with-config=kernel --with-tirpc=1 --without-python --with-linux=/nix/store/ym786qjgdfn0cdj4mjhimf3vgv04frfb-linux-6.12.42-dev/lib/modules/6.12.42/source --with-linux-obj=/nix/store/ym786qjgdfn0cdj4mjhimf3vgv04frfb-linux-6.12.42-dev/lib/modules/6.12.42/build ARCH=x86_64 CROSS_COMPILE= KBUILD_OUTPUT=/nix/store/ym786qjgdfn0cdj4mjhimf3vgv04frfb-linux-6.12.42-dev/lib/modules/6.12.42/build
```

with [staging next](https://cache.nixos.org/log/wpgl41fvhxmbq86gpy3jahakhx8irkgk-zfs-kernel-2.3.3-6.12.42.drv) due to passing `kernelModuleMakeFlags` to the configureFlags (which is now more populated):

```
configure flags: --disable-static --disable-dependency-tracking --prefix=/nix/store/q91da6m9dv96q4yfqpp2wrmnkq67v7fr-zfs-kernel-2.3.3-6.12.42 --with-config=kernel --with-tirpc=1 --without-python --with-linux=/nix/store/s4dajlr1igxk8wvxafg7pq3rkvg4r3jb-linux-6.12.42-dev/lib/modules/6.12.42/source --with-linux-obj=/nix/store/s4dajlr1igxk8wvxafg7pq3rkvg4r3jb-linux-6.12.42-dev/lib/modules/6.12.42/build CC=/nix/store/qdknxw57cwy1jkrhq7fzmiis73j42jv6-gcc-14.3.0/bin/gcc LD=/nix/store/xrwdb41dqi2ia6lr2s61w5bzfg2m71pi-binutils-2.44/bin/ld AR=/nix/store/bcw9f6r9v2fm3kv7d15fcrya0mf34xds-gcc-wrapper-14.3.0/bin/ar NM=/nix/store/bcw9f6r9v2fm3kv7d15fcrya0mf34xds-gcc-wrapper-14.3.0/bin/nm STRIP=/nix/store/xrwdb41dqi2ia6lr2s61w5bzfg2m71pi-binutils-2.44/bin/strip OBJCOPY=/nix/store/bcw9f6r9v2fm3kv7d15fcrya0mf34xds-gcc-wrapper-14.3.0/bin/objcopy OBJDUMP=/nix/store/bcw9f6r9v2fm3kv7d15fcrya0mf34xds-gcc-wrapper-14.3.0/bin/objdump READELF=/nix/store/bcw9f6r9v2fm3kv7d15fcrya0mf34xds-gcc-wrapper-14.3.0/bin/readelf HOSTCC=/nix/store/bcw9f6r9v2fm3kv7d15fcrya0mf34xds-gcc-wrapper-14.3.0/bin/cc HOSTCXX=/nix/store/bcw9f6r9v2fm3kv7d15fcrya0mf34xds-gcc-wrapper-14.3.0/bin/c++ HOSTAR=/nix/store/ky2x48xfid0nn5arablpwlnsngj70gws-binutils-wrapper-2.44/bin/ar HOSTLD=/nix/store/ky2x48xfid0nn5arablpwlnsngj70gws-binutils-wrapper-2.44/bin/ld ARCH=x86_64 CROSS_COMPILE= KBUILD_OUTPUT=/nix/store/s4dajlr1igxk8wvxafg7pq3rkvg4r3jb-linux-6.12.42-dev/lib/modules/6.12.42/build
```

When unseting CC for kernelmodule builds (and keep the rest the same), is also actually builds fine.
 
It then  uses `/nix/store/qdknxw57cwy1jkrhq7fzmiis73j42jv6-gcc-14.3.0/bin/gcc`  for the build.
