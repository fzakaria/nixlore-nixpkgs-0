From: "carbonnelleg" <carbonnelleg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: evdi
Date: Sat, 06 Dec 2025 20:49:37 +0000
Message-ID: <467780.c3621101035@nixpkgs.nixlore.dev>
In-Reply-To: <467780@nixpkgs.nixlore.dev>
References: <467780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/467780#issuecomment-3621101035
X-GitHub-Login: carbonnelleg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same problem here, even the latest kernel (6.18) module fails to build with similar error output

```
nix shell "nixpkgs#linuxPackages_latest.evdi"
```

Tested on NixOS 25.11 and yields:

```
error: Cannot build '/nix/store/mgsw5zpmbci129sms41ln1sys7knbppa-evdi-1.14.11.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/011l1s6azjda3lws7f1dd9sr97xdcqm9-evdi-1.14.11
       Last 25 log lines:
       >       |                     ^~
       > In file included from /nix/store/pyix2bwixdp8yw4qlhqv5xsxygyf6nhy-linux-6.18-dev/lib/modules/6.18.0/source/include/linux/swap.h:13:
       > /nix/store/pyix2bwixdp8yw4qlhqv5xsxygyf6nhy-linux-6.18-dev/lib/modules/6.18.0/source/include/linux/pagemap.h: In function 'mapping_set_folio_order_range':
       > /nix/store/pyix2bwixdp8yw4qlhqv5xsxygyf6nhy-linux-6.18-dev/lib/modules/6.18.0/source/include/linux/pagemap.h:428:17: warning: comparison of integer expressions of different signedness: 'unsigned int' and 'int' [-Wsign-compare]
       >   428 |         if (min > MAX_PAGECACHE_ORDER)
       >       |                 ^
       > /nix/store/pyix2bwixdp8yw4qlhqv5xsxygyf6nhy-linux-6.18-dev/lib/modules/6.18.0/source/include/linux/pagemap.h:431:17: warning: comparison of integer expressions of different signedness: 'unsigned int' and 'int' [-Wsign-compare]
       >   431 |         if (max > MAX_PAGECACHE_ORDER)
       >       |                 ^
       > evdi_modeset.c: In function 'evdi_cursor_atomic_update':
       > evdi_modeset.c:346:39: error: 'struct drm_device' has no member named 'struct_mutex'
       >   346 |                 mutex_lock(&plane->dev->struct_mutex);
       >       |                                       ^~
       > evdi_modeset.c:372:41: error: 'struct drm_device' has no member named 'struct_mutex'
       >   372 |                 mutex_unlock(&plane->dev->struct_mutex);
       >       |                                         ^~
       > make[5]: *** [/nix/store/pyix2bwixdp8yw4qlhqv5xsxygyf6nhy-linux-6.18-dev/lib/modules/6.18.0/source/scripts/Makefile.build:287: evdi_modeset.o] Error 1
       > make[4]: *** [/nix/store/pyix2bwixdp8yw4qlhqv5xsxygyf6nhy-linux-6.18-dev/lib/modules/6.18.0/source/Makefile:2010: .] Error 2
       > make[3]: *** [/nix/store/pyix2bwixdp8yw4qlhqv5xsxygyf6nhy-linux-6.18-dev/lib/modules/6.18.0/source/Makefile:248: __sub-make] Error 2
       > make[3]: Leaving directory '/build/source/module'
       > make[2]: *** [/nix/store/pyix2bwixdp8yw4qlhqv5xsxygyf6nhy-linux-6.18-dev/lib/modules/6.18.0/source/Makefile:248: __sub-make] Error 2
       > make[2]: Leaving directory '/nix/store/pyix2bwixdp8yw4qlhqv5xsxygyf6nhy-linux-6.18-dev/lib/modules/6.18.0/build'
       > make[1]: *** [Makefile:83: module] Error 2
       > make[1]: Leaving directory '/build/source/module'
       > make: *** [Makefile:13: module] Error 2
       For full logs, run:
         nix log /nix/store/mgsw5zpmbci129sms41ln1sys7knbppa-evdi-1.14.11.drv
```

Changing to nixpkgs#linuxPackages_6_17 solves the issue.
The latest release of evdi was written for linux kernel version 6.17 (see https://github.com/DisplayLink/evdi/releases/tag/v1.14.11)
