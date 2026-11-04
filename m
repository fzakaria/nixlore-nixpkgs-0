From: "jemand771" <jemand771@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coccinelle: 1.3.1 -> 1.3.3
Date: Wed, 04 Nov 2026 00:53:05 +0000
Message-ID: <582934.c6619489765@nixpkgs.nixlore.dev>
In-Reply-To: <582934@nixpkgs.nixlore.dev>
References: <582934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582934#issuecomment-6619489765
X-GitHub-Login: jemand771
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 582934`
Commit: `50cd1de7e72a07d020b3a41f2d0d1f9a67077f21`

---
### `x86_64-linux`

  ❌ 2 packages failed to build:

- linuxPackages_xanmod.drbd (linuxKernel.packages.linux_xanmod.drbd)
- linuxPackages.drbd (linuxKernel.packages.linux_6_18.drbd)

  ✅ 12 packages built:

- coccinelle
- linuxPackages_xanmod_stable.drbd (linuxKernel.packages.linux_xanmod_latest.drbd, linuxPackages_xanmod_latest.drbd)
- cvehound
- linuxKernel.packages.linux_6_1.drbd
- linuxPackages_zen.drbd (linuxKernel.packages.linux_zen.drbd)
- linuxKernel.packages.linux_6_6.drbd
- linuxPackages_latest.drbd (linuxKernel.packages.linux_7_3.drbd)
- linuxKernel.packages.linux_7_2.drbd
- linuxKernel.packages.linux_6_12.drbd
- tests.makeHardcodeGsettingsPatch.existsFn
- tests.makeHardcodeGsettingsPatch.basic
- tests.makeHardcodeGsettingsPatch.patches

---

linuxPackages_xanmod.drbd
<pre>  522 |         err = socket-&gt;ops-&gt;connect(socket, (struct sockaddr_unsized *) &amp;peer_addr,
      |                                            ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
      |                                            |
      |                                            struct sockaddr_unsized *
/build/drbd-9.3.3/drbd/drbd_transport_tcp.c:522:44: note: expected &#x27;struct sockaddr *&#x27; but argument is of type &#x27;struct sockaddr_unsized *&#x27;
make[4]: *** [/nix/store/67vrzvm90dmwk839gybwlyld064xaznh-linux-xanmod-6.18.60-dev/lib/modules/6.18.60-xanmod1/source/scripts/Makefile.build:287: drbd_transport_tcp.o] Error 1
make[4]: *** Waiting for unfinished jobs....
/build/drbd-9.3.3/drbd/drbd_transport_lb-tcp.c: In function &#x27;dtl_try_connect&#x27;:
/build/drbd-9.3.3/drbd/drbd_transport_lb-tcp.c:706:40: error: passing argument 2 of &#x27;sock-&gt;ops-&gt;connect&#x27; from incompatible pointer type [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wincompatible-pointer-types-Wincompatible-pointer-types8;;]
  706 |         err = sock-&gt;ops-&gt;connect(sock, (struct sockaddr_unsized *) &amp;peer_addr,
      |                                        ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
      |                                        |
      |                                        struct sockaddr_unsized *
/build/drbd-9.3.3/drbd/drbd_transport_lb-tcp.c:706:40: note: expected &#x27;struct sockaddr *&#x27; but argument is of type &#x27;struct sockaddr_unsized *&#x27;
make[4]: *** [/nix/store/67vrzvm90dmwk839gybwlyld064xaznh-linux-xanmod-6.18.60-dev/lib/modules/6.18.60-xanmod1/source/scripts/Makefile.build:287: drbd_transport_lb-tcp.o] Error 1
make[3]: *** [/nix/store/67vrzvm90dmwk839gybwlyld064xaznh-linux-xanmod-6.18.60-dev/lib/modules/6.18.60-xanmod1/source/Makefile:2055: .] Error 2
make[2]: *** [/nix/store/67vrzvm90dmwk839gybwlyld064xaznh-linux-xanmod-6.18.60-dev/lib/modules/6.18.60-xanmod1/source/Makefile:248: __sub-make] Error 2
make[1]: *** [Makefile:248: kbuild] Error 2
make[1]: Leaving directory &#x27;/build/drbd-9.3.3/drbd&#x27;
make: *** [Makefile:127: module] Error 2</pre>

linuxPackages.drbd
<pre>  706 |         err = sock-&gt;ops-&gt;connect(sock, (struct sockaddr_unsized *) &amp;peer_addr,
      |                                        ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
      |                                        |
      |                                        struct sockaddr_unsized *
/build/drbd-9.3.3/drbd/drbd_transport_lb-tcp.c:706:40: note: expected &#x27;struct sockaddr *&#x27; but argument is of type &#x27;struct sockaddr_unsized *&#x27;
/build/drbd-9.3.3/drbd/drbd_transport_tcp.c: In function &#x27;dtt_try_connect&#x27;:
/build/drbd-9.3.3/drbd/drbd_transport_tcp.c:522:44: error: passing argument 2 of &#x27;socket-&gt;ops-&gt;connect&#x27; from incompatible pointer type [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wincompatible-pointer-types-Wincompatible-pointer-types8;;]
  522 |         err = socket-&gt;ops-&gt;connect(socket, (struct sockaddr_unsized *) &amp;peer_addr,
      |                                            ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
      |                                            |
      |                                            struct sockaddr_unsized *
/build/drbd-9.3.3/drbd/drbd_transport_tcp.c:522:44: note: expected &#x27;struct sockaddr *&#x27; but argument is of type &#x27;struct sockaddr_unsized *&#x27;
make[4]: *** [/nix/store/wxzm8naavxk8q0zpwvp9lqv2b4z93qsy-linux-6.18.60-dev/lib/modules/6.18.60/source/scripts/Makefile.build:287: drbd_transport_lb-tcp.o] Error 1
make[4]: *** Waiting for unfinished jobs....
make[4]: *** [/nix/store/wxzm8naavxk8q0zpwvp9lqv2b4z93qsy-linux-6.18.60-dev/lib/modules/6.18.60/source/scripts/Makefile.build:287: drbd_transport_tcp.o] Error 1
make[3]: *** [/nix/store/wxzm8naavxk8q0zpwvp9lqv2b4z93qsy-linux-6.18.60-dev/lib/modules/6.18.60/source/Makefile:2050: .] Error 2
make[2]: *** [/nix/store/wxzm8naavxk8q0zpwvp9lqv2b4z93qsy-linux-6.18.60-dev/lib/modules/6.18.60/source/Makefile:248: __sub-make] Error 2
make[1]: *** [Makefile:248: kbuild] Error 2
make[1]: Leaving directory &#x27;/build/drbd-9.3.3/drbd&#x27;
make: *** [Makefile:127: module] Error 2</pre>
