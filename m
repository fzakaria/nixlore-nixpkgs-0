From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] maintainers: add kacper-uminski, pyml: 20231101 -> 20250807, infer: init at 1.3.0, codechecker: 6.24.0 -> 6.28.0
Date: Mon, 13 Jul 2026 15:29:35 +0000
Message-ID: <535237.c4959651180@nixpkgs.nixlore.dev>
In-Reply-To: <535237@nixpkgs.nixlore.dev>
References: <535237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535237#issuecomment-4959651180
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 535237`
Commit: `9c9caec86fedc8ec80087aad4ff95253cfaa4890`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- infer
- linuxPackages_latest.drbd (linuxKernel.packages.linux_7_1.drbd)
- linuxPackages_xanmod_latest.drbd (linuxKernel.packages.linux_xanmod_latest.drbd, linuxPackages_xanmod_stable.drbd)
- linuxPackages_zen.drbd (linuxKernel.packages.linux_zen.drbd)

  :white_check_mark: 12 packages built:

- coccinelle
- codechecker
- cvehound
- linuxKernel.packages.linux_5_15.drbd
- linuxKernel.packages.linux_6_1.drbd
- linuxKernel.packages.linux_6_12.drbd
- linuxPackages.drbd (linuxKernel.packages.linux_6_18.drbd)
- linuxKernel.packages.linux_6_6.drbd
- linuxPackages_xanmod.drbd (linuxKernel.packages.linux_xanmod.drbd)
- tests.makeHardcodeGsettingsPatch.basic
- tests.makeHardcodeGsettingsPatch.existsFn
- tests.makeHardcodeGsettingsPatch.patches

---

Error logs: `x86_64-linux`

linuxPackages_latest.drbd
<pre>drbd_transport_tcp.c:498:41: note: expected &#x27;struct sockaddr_unsized *&#x27; but argument is of type &#x27;struct sockaddr *&#x27;
drbd_transport_tcp.c:505:44: error: passing argument 2 of &#x27;socket-&gt;ops-&gt;connect&#x27; from incompatible pointer type [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wincompatible-pointer-types-Wincompatible-pointer-types8;;]
  505 |         what = &quot;connect&quot;;
      |                                            ^
      |                                            |
      |                                            struct sockaddr *
drbd_transport_tcp.c:505:44: note: expected &#x27;struct sockaddr_unsized *&#x27; but argument is of type &#x27;struct sockaddr *&#x27;
drbd_transport_tcp.c: In function &#x27;dtt_init_listener&#x27;:
drbd_transport_tcp.c:1033:38: error: passing argument 2 of &#x27;s_listen-&gt;ops-&gt;bind&#x27; from incompatible pointer type [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wincompatible-pointer-types-Wincompatible-pointer-types8;;]
 1033 |
      |                                      ^
      |                                      |
      |                                      struct sockaddr *
drbd_transport_tcp.c:1033:38: note: expected &#x27;struct sockaddr_unsized *&#x27; but argument is of type &#x27;struct sockaddr *&#x27;
make[4]: *** [/nix/store/daqcqrnnclq6n2i5ryhx212k3baxjd2l-linux-7.1.3-dev/lib/modules/7.1.3/source/scripts/Makefile.build:289: drbd_transport_tcp.o] Error 1
make[3]: *** [/nix/store/daqcqrnnclq6n2i5ryhx212k3baxjd2l-linux-7.1.3-dev/lib/modules/7.1.3/source/Makefile:2159: .] Error 2
make[2]: *** [/nix/store/daqcqrnnclq6n2i5ryhx212k3baxjd2l-linux-7.1.3-dev/lib/modules/7.1.3/source/Makefile:248: __sub-make] Error 2
make[1]: *** [Makefile:248: kbuild] Error 2
make[1]: Leaving directory &#x27;/build/drbd-9.2.16/drbd&#x27;
make: *** [Makefile:131: module] Error 2</pre>

linuxPackages_xanmod_latest.drbd
<pre>drbd_transport_lb-tcp.c:626:37: note: expected &#x27;struct sockaddr_unsized *&#x27; but argument is of type &#x27;struct sockaddr *&#x27;
drbd_transport_lb-tcp.c:632:40: error: passing argument 2 of &#x27;sock-&gt;ops-&gt;connect&#x27; from incompatible pointer type [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wincompatible-pointer-types-Wincompatible-pointer-types8;;]
  632 |         what = &quot;connect&quot;;
      |                                        ^
      |                                        |
      |                                        struct sockaddr *
drbd_transport_lb-tcp.c:632:40: note: expected &#x27;struct sockaddr_unsized *&#x27; but argument is of type &#x27;struct sockaddr *&#x27;
drbd_transport_lb-tcp.c: In function &#x27;dtl_init_listener&#x27;:
drbd_transport_lb-tcp.c:1081:38: error: passing argument 2 of &#x27;s_listen-&gt;ops-&gt;bind&#x27; from incompatible pointer type [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wincompatible-pointer-types-Wincompatible-pointer-types8;;]
 1081 |
      |                                      ^
      |                                      |
      |                                      struct sockaddr *
drbd_transport_lb-tcp.c:1081:38: note: expected &#x27;struct sockaddr_unsized *&#x27; but argument is of type &#x27;struct sockaddr *&#x27;
make[4]: *** [/nix/store/4vi5x1b557ykic1bfw64l61ds8s1jxm3-linux-xanmod-7.1.3-dev/lib/modules/7.1.3-xanmod1/source/scripts/Makefile.build:289: drbd_transport_lb-tcp.o] Error 1
make[3]: *** [/nix/store/4vi5x1b557ykic1bfw64l61ds8s1jxm3-linux-xanmod-7.1.3-dev/lib/modules/7.1.3-xanmod1/source/Makefile:2172: .] Error 2
make[2]: *** [/nix/store/4vi5x1b557ykic1bfw64l61ds8s1jxm3-linux-xanmod-7.1.3-dev/lib/modules/7.1.3-xanmod1/source/Makefile:248: __sub-make] Error 2
make[1]: *** [Makefile:248: kbuild] Error 2
make[1]: Leaving directory &#x27;/build/drbd-9.2.16/drbd&#x27;
make: *** [Makefile:131: module] Error 2</pre>

linuxPackages_zen.drbd
<pre>drbd_transport_tcp.c:498:41: note: expected &#x27;struct sockaddr_unsized *&#x27; but argument is of type &#x27;struct sockaddr *&#x27;
drbd_transport_tcp.c:505:44: error: passing argument 2 of &#x27;socket-&gt;ops-&gt;connect&#x27; from incompatible pointer type [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wincompatible-pointer-types-Wincompatible-pointer-types8;;]
  505 |         what = &quot;connect&quot;;
      |                                            ^
      |                                            |
      |                                            struct sockaddr *
drbd_transport_tcp.c:505:44: note: expected &#x27;struct sockaddr_unsized *&#x27; but argument is of type &#x27;struct sockaddr *&#x27;
drbd_transport_tcp.c: In function &#x27;dtt_init_listener&#x27;:
drbd_transport_tcp.c:1033:38: error: passing argument 2 of &#x27;s_listen-&gt;ops-&gt;bind&#x27; from incompatible pointer type [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wincompatible-pointer-types-Wincompatible-pointer-types8;;]
 1033 |
      |                                      ^
      |                                      |
      |                                      struct sockaddr *
drbd_transport_tcp.c:1033:38: note: expected &#x27;struct sockaddr_unsized *&#x27; but argument is of type &#x27;struct sockaddr *&#x27;
make[4]: *** [/nix/store/d8ybm9gdrhrbg0vy4k9lrypz4hqbf5ma-linux-zen-7.1.2-dev/lib/modules/7.1.2-zen1/source/scripts/Makefile.build:289: drbd_transport_tcp.o] Error 1
make[3]: *** [/nix/store/d8ybm9gdrhrbg0vy4k9lrypz4hqbf5ma-linux-zen-7.1.2-dev/lib/modules/7.1.2-zen1/source/Makefile:2142: .] Error 2
make[2]: *** [/nix/store/d8ybm9gdrhrbg0vy4k9lrypz4hqbf5ma-linux-zen-7.1.2-dev/lib/modules/7.1.2-zen1/source/Makefile:248: __sub-make] Error 2
make[1]: *** [Makefile:248: kbuild] Error 2
make[1]: Leaving directory &#x27;/build/drbd-9.2.16/drbd&#x27;
make: *** [Makefile:131: module] Error 2</pre>
