From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] linuxPackages.drbd: fix build with Linux 6.18.57
Date: Tue, 20 Oct 2026 03:42:27 +0000
Message-ID: <576199.c6282808233@nixpkgs.nixlore.dev>
In-Reply-To: <576199@nixpkgs.nixlore.dev>
References: <576199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576199#issuecomment-6282808233
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 576199 --extra-nixpkgs-config '{ allowBroken = false; }'`
Commit: `233bafc4a7373f9e8ff4268de6a104ab36eb17b4`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- linuxKernel.packages.linux_7_2.drbd
- linuxKernel.packages.linux_7_3.drbd
- linuxKernel.packages.linux_xanmod_latest.drbd (linuxKernel.packages.linux_xanmod_stable.drbd)
- linuxKernel.packages.linux_zen.drbd

  :white_check_mark: 6 packages built:

- linuxKernel.packages.linux_5_15.drbd
- linuxKernel.packages.linux_6_1.drbd
- linuxKernel.packages.linux_6_12.drbd
- linuxKernel.packages.linux_6_18.drbd
- linuxKernel.packages.linux_6_6.drbd
- linuxKernel.packages.linux_xanmod.drbd

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- linuxKernel.packages.linux_7_2.drbd
- linuxKernel.packages.linux_7_3.drbd

  :white_check_mark: 5 packages built:

- linuxKernel.packages.linux_5_15.drbd
- linuxKernel.packages.linux_6_1.drbd
- linuxKernel.packages.linux_6_12.drbd
- linuxKernel.packages.linux_6_18.drbd
- linuxKernel.packages.linux_6_6.drbd

---
### `aarch64-darwin`

---

Error logs: `x86_64-linux`

linuxKernel.packages.linux_7_2.drbd
<pre>  632 |         what = &quot;connect&quot;;
      |                                        ^
      |                                        |
      |                                        struct sockaddr *
drbd_transport_lb-tcp.c:632:40: note: expected &#x27;struct sockaddr_unsized *&#x27; but argument is of type &#x27;struct sockaddr *&#x27;
make[4]: *** [/nix/store/xng63phniykh1j8m1pnpsrcr48wwlg51-linux-7.2.11-dev/lib/modules/7.2.11/source/scripts/Makefile.build:289: drbd_transport_lb-tcp.o] Error 1
make[4]: *** Waiting for unfinished jobs....
drbd_transport_tcp.c: In function &#x27;dtt_try_connect&#x27;:
drbd_transport_tcp.c:505:44: error: passing argument 2 of &#x27;socket-&gt;ops-&gt;connect&#x27; from incompatible pointer type [8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Warning-Options.html#index-Wincompatible-pointer-types-Wincompatible-pointer-types8;;]
  505 |         what = &quot;connect&quot;;
      |                                            ^
      |                                            |
      |                                            struct sockaddr *
drbd_transport_tcp.c:505:44: note: expected &#x27;struct sockaddr_unsized *&#x27; but argument is of type &#x27;struct sockaddr *&#x27;
make[4]: *** [/nix/store/xng63phniykh1j8m1pnpsrcr48wwlg51-linux-7.2.11-dev/lib/modules/7.2.11/source/scripts/Makefile.build:289: drbd_transport_tcp.o] Error 1
make[3]: *** [/nix/store/xng63phniykh1j8m1pnpsrcr48wwlg51-linux-7.2.11-dev/lib/modules/7.2.11/source/Makefile:2198: .] Error 2
make[2]: *** [/nix/store/xng63phniykh1j8m1pnpsrcr48wwlg51-linux-7.2.11-dev/lib/modules/7.2.11/source/Makefile:248: __sub-make] Error 2
make[1]: *** [Makefile:248: kbuild] Error 2
make[1]: Leaving directory &#x27;/build/drbd-9.2.16/drbd&#x27;
make: *** [Makefile:131: module] Error 2</pre>

linuxKernel.packages.linux_7_3.drbd
<pre>  632 |         what = &quot;connect&quot;;
      |                                        ^
      |                                        |
      |                                        struct sockaddr *
drbd_transport_lb-tcp.c:632:40: note: expected &#x27;struct sockaddr_unsized *&#x27; but argument is of type &#x27;struct sockaddr *&#x27;
make[4]: *** [/nix/store/nwbp0bvjzvhbf4w6mximhl3ws44vrrj3-linux-7.3-dev/lib/modules/7.3.0/source/scripts/Makefile.build:290: drbd_transport_lb-tcp.o] Error 1
make[4]: *** Waiting for unfinished jobs....
drbd_transport_tcp.c: In function &#x27;dtt_try_connect&#x27;:
drbd_transport_tcp.c:505:44: error: passing argument 2 of &#x27;socket-&gt;ops-&gt;connect&#x27; from incompatible pointer type [8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Warning-Options.html#index-Wincompatible-pointer-types-Wincompatible-pointer-types8;;]
  505 |         what = &quot;connect&quot;;
      |                                            ^
      |                                            |
      |                                            struct sockaddr *
drbd_transport_tcp.c:505:44: note: expected &#x27;struct sockaddr_unsized *&#x27; but argument is of type &#x27;struct sockaddr *&#x27;
make[4]: *** [/nix/store/nwbp0bvjzvhbf4w6mximhl3ws44vrrj3-linux-7.3-dev/lib/modules/7.3.0/source/scripts/Makefile.build:290: drbd_transport_tcp.o] Error 1
make[3]: *** [/nix/store/nwbp0bvjzvhbf4w6mximhl3ws44vrrj3-linux-7.3-dev/lib/modules/7.3.0/source/Makefile:2229: .] Error 2
make[2]: *** [/nix/store/nwbp0bvjzvhbf4w6mximhl3ws44vrrj3-linux-7.3-dev/lib/modules/7.3.0/source/Makefile:248: __sub-make] Error 2
make[1]: *** [Makefile:248: kbuild] Error 2
make[1]: Leaving directory &#x27;/build/drbd-9.2.16/drbd&#x27;
make: *** [Makefile:131: module] Error 2</pre>

linuxKernel.packages.linux_xanmod_latest.drbd
<pre>  632 |         what = &quot;connect&quot;;
      |                                        ^
      |                                        |
      |                                        struct sockaddr *
drbd_transport_lb-tcp.c:632:40: note: expected &#x27;struct sockaddr_unsized *&#x27; but argument is of type &#x27;struct sockaddr *&#x27;
drbd_transport_tcp.c: In function &#x27;dtt_try_connect&#x27;:
drbd_transport_tcp.c:505:44: error: passing argument 2 of &#x27;socket-&gt;ops-&gt;connect&#x27; from incompatible pointer type [8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Warning-Options.html#index-Wincompatible-pointer-types-Wincompatible-pointer-types8;;]
  505 |         what = &quot;connect&quot;;
      |                                            ^
      |                                            |
      |                                            struct sockaddr *
drbd_transport_tcp.c:505:44: note: expected &#x27;struct sockaddr_unsized *&#x27; but argument is of type &#x27;struct sockaddr *&#x27;
make[4]: *** [/nix/store/38ji68ggydgi5h8xgriql81249pprlz2-linux-xanmod-7.2.11-dev/lib/modules/7.2.11-xanmod1/source/scripts/Makefile.build:289: drbd_transport_lb-tcp.o] Error 1
make[4]: *** Waiting for unfinished jobs....
make[4]: *** [/nix/store/38ji68ggydgi5h8xgriql81249pprlz2-linux-xanmod-7.2.11-dev/lib/modules/7.2.11-xanmod1/source/scripts/Makefile.build:289: drbd_transport_tcp.o] Error 1
make[3]: *** [/nix/store/38ji68ggydgi5h8xgriql81249pprlz2-linux-xanmod-7.2.11-dev/lib/modules/7.2.11-xanmod1/source/Makefile:2211: .] Error 2
make[2]: *** [/nix/store/38ji68ggydgi5h8xgriql81249pprlz2-linux-xanmod-7.2.11-dev/lib/modules/7.2.11-xanmod1/source/Makefile:248: __sub-make] Error 2
make[1]: *** [Makefile:248: kbuild] Error 2
make[1]: Leaving directory &#x27;/build/drbd-9.2.16/drbd&#x27;
make: *** [Makefile:131: module] Error 2</pre>

linuxKernel.packages.linux_zen.drbd
<pre>  505 |         what = &quot;connect&quot;;
      |                                            ^
      |                                            |
      |                                            struct sockaddr *
drbd_transport_tcp.c:505:44: note: expected &#x27;struct sockaddr_unsized *&#x27; but argument is of type &#x27;struct sockaddr *&#x27;
make[4]: *** [/nix/store/szcppk91xfv8pl595mzrqncpn2lssgc1-linux-zen-7.2.11-dev/lib/modules/7.2.11-zen1/source/scripts/Makefile.build:289: drbd_transport_tcp.o] Error 1
make[4]: *** Waiting for unfinished jobs....
drbd_transport_lb-tcp.c: In function &#x27;dtl_try_connect&#x27;:
drbd_transport_lb-tcp.c:632:40: error: passing argument 2 of &#x27;sock-&gt;ops-&gt;connect&#x27; from incompatible pointer type [8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Warning-Options.html#index-Wincompatible-pointer-types-Wincompatible-pointer-types8;;]
  632 |         what = &quot;connect&quot;;
      |                                        ^
      |                                        |
      |                                        struct sockaddr *
drbd_transport_lb-tcp.c:632:40: note: expected &#x27;struct sockaddr_unsized *&#x27; but argument is of type &#x27;struct sockaddr *&#x27;
make[4]: *** [/nix/store/szcppk91xfv8pl595mzrqncpn2lssgc1-linux-zen-7.2.11-dev/lib/modules/7.2.11-zen1/source/scripts/Makefile.build:289: drbd_transport_lb-tcp.o] Error 1
make[3]: *** [/nix/store/szcppk91xfv8pl595mzrqncpn2lssgc1-linux-zen-7.2.11-dev/lib/modules/7.2.11-zen1/source/Makefile:2201: .] Error 2
make[2]: *** [/nix/store/szcppk91xfv8pl595mzrqncpn2lssgc1-linux-zen-7.2.11-dev/lib/modules/7.2.11-zen1/source/Makefile:248: __sub-make] Error 2
make[1]: *** [Makefile:248: kbuild] Error 2
make[1]: Leaving directory &#x27;/build/drbd-9.2.16/drbd&#x27;
make: *** [Makefile:131: module] Error 2</pre>

---

linuxKernel.packages.linux_7_2.drbd
<pre>  632 |         what = &quot;connect&quot;;
      |                                        ^
      |                                        |
      |                                        struct sockaddr *
drbd_transport_lb-tcp.c:632:40: note: expected &#x27;struct sockaddr_unsized *&#x27; but argument is of type &#x27;struct sockaddr *&#x27;
drbd_transport_tcp.c: In function &#x27;dtt_try_connect&#x27;:
drbd_transport_tcp.c:505:44: error: passing argument 2 of &#x27;socket-&gt;ops-&gt;connect&#x27; from incompatible pointer type [8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Warning-Options.html#index-Wincompatible-pointer-types-Wincompatible-pointer-types8;;]
  505 |         what = &quot;connect&quot;;
      |                                            ^
      |                                            |
      |                                            struct sockaddr *
drbd_transport_tcp.c:505:44: note: expected &#x27;struct sockaddr_unsized *&#x27; but argument is of type &#x27;struct sockaddr *&#x27;
make[4]: *** [/nix/store/v84ysbp7iw3csp12qlb7irbydrkg3nmv-linux-7.2.11-dev/lib/modules/7.2.11/source/scripts/Makefile.build:289: drbd_transport_tcp.o] Error 1
make[4]: *** Waiting for unfinished jobs....
make[4]: *** [/nix/store/v84ysbp7iw3csp12qlb7irbydrkg3nmv-linux-7.2.11-dev/lib/modules/7.2.11/source/scripts/Makefile.build:289: drbd_transport_lb-tcp.o] Error 1
make[3]: *** [/nix/store/v84ysbp7iw3csp12qlb7irbydrkg3nmv-linux-7.2.11-dev/lib/modules/7.2.11/source/Makefile:2198: .] Error 2
make[2]: *** [/nix/store/v84ysbp7iw3csp12qlb7irbydrkg3nmv-linux-7.2.11-dev/lib/modules/7.2.11/source/Makefile:248: __sub-make] Error 2
make[1]: *** [Makefile:248: kbuild] Error 2
make[1]: Leaving directory &#x27;/build/drbd-9.2.16/drbd&#x27;
make: *** [Makefile:131: module] Error 2</pre>

linuxKernel.packages.linux_7_3.drbd
<pre>  632 |         what = &quot;connect&quot;;
      |                                        ^
      |                                        |
      |                                        struct sockaddr *
drbd_transport_lb-tcp.c:632:40: note: expected &#x27;struct sockaddr_unsized *&#x27; but argument is of type &#x27;struct sockaddr *&#x27;
drbd_transport_tcp.c: In function &#x27;dtt_try_connect&#x27;:
drbd_transport_tcp.c:505:44: error: passing argument 2 of &#x27;socket-&gt;ops-&gt;connect&#x27; from incompatible pointer type [8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Warning-Options.html#index-Wincompatible-pointer-types-Wincompatible-pointer-types8;;]
  505 |         what = &quot;connect&quot;;
      |                                            ^
      |                                            |
      |                                            struct sockaddr *
drbd_transport_tcp.c:505:44: note: expected &#x27;struct sockaddr_unsized *&#x27; but argument is of type &#x27;struct sockaddr *&#x27;
make[4]: *** [/nix/store/y4qqxxzccqh23v3bd3a3hk5hpvhnqhs4-linux-7.3-dev/lib/modules/7.3.0/source/scripts/Makefile.build:290: drbd_transport_lb-tcp.o] Error 1
make[4]: *** Waiting for unfinished jobs....
make[4]: *** [/nix/store/y4qqxxzccqh23v3bd3a3hk5hpvhnqhs4-linux-7.3-dev/lib/modules/7.3.0/source/scripts/Makefile.build:290: drbd_transport_tcp.o] Error 1
make[3]: *** [/nix/store/y4qqxxzccqh23v3bd3a3hk5hpvhnqhs4-linux-7.3-dev/lib/modules/7.3.0/source/Makefile:2229: .] Error 2
make[2]: *** [/nix/store/y4qqxxzccqh23v3bd3a3hk5hpvhnqhs4-linux-7.3-dev/lib/modules/7.3.0/source/Makefile:248: __sub-make] Error 2
make[1]: *** [Makefile:248: kbuild] Error 2
make[1]: Leaving directory &#x27;/build/drbd-9.2.16/drbd&#x27;
make: *** [Makefile:131: module] Error 2</pre>
