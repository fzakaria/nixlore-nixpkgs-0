From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.morse-driver: init at 1.16.4
Date: Wed, 03 Dec 2025 13:46:50 +0000
Message-ID: <458358.c3606939340@nixpkgs.nixlore.dev>
In-Reply-To: <458358@nixpkgs.nixlore.dev>
References: <458358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458358#issuecomment-3606939340
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 458358`
Commit: `2d91531a4497ad2f543e8066eebcec1fe6cbe610`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- linuxPackages_latest.morse-driver

  :white_check_mark: 11 packages built:

- linuxKernel.packages.linux_5_10.morse-driver
- linuxKernel.packages.linux_5_15.morse-driver
- linuxKernel.packages.linux_6_1.morse-driver
- linuxPackages.morse-driver (linuxKernel.packages.linux_6_12.morse-driver)
- linuxKernel.packages.linux_hardened.morse-driver (linuxKernel.packages.linux_6_12_hardened.morse-driver)
- linuxKernel.packages.linux_6_17.morse-driver
- linuxKernel.packages.linux_6_6.morse-driver
- linuxPackages_lqx.morse-driver (linuxKernel.packages.linux_lqx.morse-driver)
- linuxPackages_xanmod.morse-driver (linuxKernel.packages.linux_xanmod.morse-driver)
- linuxPackages_xanmod_latest.morse-driver (linuxKernel.packages.linux_xanmod_latest.morse-driver, linuxPackages_xanmod_stable.morse-driver)
- linuxPackages_zen.morse-driver (linuxKernel.packages.linux_zen.morse-driver)

---
### `aarch64-linux`

  :x: 8 packages failed to build:

- linuxKernel.packages.linux_5_10.morse-driver
- linuxKernel.packages.linux_5_15.morse-driver
- linuxKernel.packages.linux_6_1.morse-driver
- linuxPackages.morse-driver (linuxKernel.packages.linux_6_12.morse-driver)
- linuxKernel.packages.linux_hardened.morse-driver (linuxKernel.packages.linux_6_12_hardened.morse-driver)
- linuxKernel.packages.linux_6_17.morse-driver
- linuxKernel.packages.linux_6_6.morse-driver
- linuxPackages_latest.morse-driver

---

Error logs: `x86_64-linux`

linuxPackages_latest.morse-driver
<pre> 4876 |             (chan_s1g &amp;&amp; (chan_s1g-&gt;ch.flags &amp; IEEE80211_CHAN_4MHZ)) ? 4 :
      |                                                ^~~~~~~~~~~~~~~~~~~
      |                                                IEEE80211_CHAN_5GHZ
mac.c:4877:48: error: &#x27;IEEE80211_CHAN_2MHZ&#x27; undeclared (first use in this function); did you mean &#x27;IEEE80211_CHAN_2GHZ&#x27;?
 4877 |             (chan_s1g &amp;&amp; (chan_s1g-&gt;ch.flags &amp; IEEE80211_CHAN_2MHZ)) ? 2 :
      |                                                ^~~~~~~~~~~~~~~~~~~
      |                                                IEEE80211_CHAN_2GHZ
mac.c:4878:48: error: &#x27;IEEE80211_CHAN_1MHZ&#x27; undeclared (first use in this function); did you mean &#x27;IEEE80211_CHAN_5GHZ&#x27;?
 4878 |             (chan_s1g &amp;&amp; (chan_s1g-&gt;ch.flags &amp; IEEE80211_CHAN_1MHZ)) ? 1 : -1;
      |                                                ^~~~~~~~~~~~~~~~~~~
      |                                                IEEE80211_CHAN_5GHZ
make[4]: *** [/nix/store/pyix2bwixdp8yw4qlhqv5xsxygyf6nhy-linux-6.18-dev/lib/modules/6.18.0/source/scripts/Makefile.build:287: mac.o] Error 1
make[4]: *** Waiting for unfinished jobs....
make[4]: *** [/nix/store/pyix2bwixdp8yw4qlhqv5xsxygyf6nhy-linux-6.18-dev/lib/modules/6.18.0/source/scripts/Makefile.build:556: dot11ah] Error 2
make[3]: *** [/nix/store/pyix2bwixdp8yw4qlhqv5xsxygyf6nhy-linux-6.18-dev/lib/modules/6.18.0/source/Makefile:2010: .] Error 2
make[2]: *** [/nix/store/pyix2bwixdp8yw4qlhqv5xsxygyf6nhy-linux-6.18-dev/lib/modules/6.18.0/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory &#x27;/build/source&#x27;
make[1]: *** [/nix/store/pyix2bwixdp8yw4qlhqv5xsxygyf6nhy-linux-6.18-dev/lib/modules/6.18.0/source/Makefile:248: __sub-make] Error 2
make[1]: Leaving directory &#x27;/nix/store/pyix2bwixdp8yw4qlhqv5xsxygyf6nhy-linux-6.18-dev/lib/modules/6.18.0/build&#x27;
make: *** [Makefile:181: all] Error 2</pre>

---

Error logs: `aarch64-linux`

linuxKernel.packages.linux_5_15.morse-driver
<pre>/build/source/mac.c:3419:55: error: &#x27;IEEE80211_CHAN_IGNORE&#x27; undeclared (first use in this function); did you mean &#x27;IEEE80211_CHAN_NO_HE&#x27;?
 3419 |                         ((conf-&gt;chandef.chan-&gt;flags &amp; IEEE80211_CHAN_IGNORE) == 0));
      |                                                       ^~~~~~~~~~~~~~~~~~~~~
/nix/store/skb0n1qlssni5g5aa7vm9vajkwq4vqkq-linux-5.15.196-dev/lib/modules/5.15.196/source/include/asm-generic/bug.h:121:32: note: in definition of macro &#x27;WARN_ON&#x27;
  121 |         int __ret_warn_on = !!(condition);                              \
      |                                ^~~~~~~~~
/build/source/mac.c:3418:17: note: in expansion of macro &#x27;MORSE_WARN_ON&#x27;
 3418 |                 MORSE_WARN_ON(FEATURE_ID_DEFAULT,
      |                 ^~~~~~~~~~~~~
/build/source/mac.c: In function &#x27;morse_mac_ops_config&#x27;:
/build/source/mac.c:3521:43: error: &#x27;IEEE80211_CHAN_IGNORE&#x27; undeclared (first use in this function); did you mean &#x27;IEEE80211_CHAN_NO_HE&#x27;?
 3521 |             ((conf-&gt;chandef.chan-&gt;flags &amp; IEEE80211_CHAN_IGNORE) == 0);
      |                                           ^~~~~~~~~~~~~~~~~~~~~
      |                                           IEEE80211_CHAN_NO_HE
make[2]: *** [/nix/store/skb0n1qlssni5g5aa7vm9vajkwq4vqkq-linux-5.15.196-dev/lib/modules/5.15.196/source/scripts/Makefile.build:289: /build/source/mac.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[2]: *** [/nix/store/skb0n1qlssni5g5aa7vm9vajkwq4vqkq-linux-5.15.196-dev/lib/modules/5.15.196/source/scripts/Makefile.build:552: /build/source/dot11ah] Error 2
make[1]: *** [/nix/store/skb0n1qlssni5g5aa7vm9vajkwq4vqkq-linux-5.15.196-dev/lib/modules/5.15.196/source/Makefile:1926: /build/source] Error 2
make[1]: Leaving directory &#x27;/nix/store/skb0n1qlssni5g5aa7vm9vajkwq4vqkq-linux-5.15.196-dev/lib/modules/5.15.196/build&#x27;
make: *** [Makefile:181: all] Error 2</pre>

linuxKernel.packages.linux_6_1.morse-driver
<pre>/build/source/mac.c:3419:55: error: &#x27;IEEE80211_CHAN_IGNORE&#x27; undeclared (first use in this function); did you mean &#x27;IEEE80211_CHAN_NO_HE&#x27;?
 3419 |                         ((conf-&gt;chandef.chan-&gt;flags &amp; IEEE80211_CHAN_IGNORE) == 0));
      |                                                       ^~~~~~~~~~~~~~~~~~~~~
/nix/store/jdjknfmqvlzbnlc71inpja5cd7ji2xl8-linux-6.1.158-dev/lib/modules/6.1.158/source/include/asm-generic/bug.h:122:32: note: in definition of macro &#x27;WARN_ON&#x27;
  122 |         int __ret_warn_on = !!(condition);                              \
      |                                ^~~~~~~~~
/build/source/mac.c:3418:17: note: in expansion of macro &#x27;MORSE_WARN_ON&#x27;
 3418 |                 MORSE_WARN_ON(FEATURE_ID_DEFAULT,
      |                 ^~~~~~~~~~~~~
/build/source/mac.c: In function &#x27;morse_mac_ops_config&#x27;:
/build/source/mac.c:3521:43: error: &#x27;IEEE80211_CHAN_IGNORE&#x27; undeclared (first use in this function); did you mean &#x27;IEEE80211_CHAN_NO_HE&#x27;?
 3521 |             ((conf-&gt;chandef.chan-&gt;flags &amp; IEEE80211_CHAN_IGNORE) == 0);
      |                                           ^~~~~~~~~~~~~~~~~~~~~
      |                                           IEEE80211_CHAN_NO_HE
make[2]: *** [/nix/store/jdjknfmqvlzbnlc71inpja5cd7ji2xl8-linux-6.1.158-dev/lib/modules/6.1.158/source/scripts/Makefile.build:250: /build/source/mac.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[2]: *** [/nix/store/jdjknfmqvlzbnlc71inpja5cd7ji2xl8-linux-6.1.158-dev/lib/modules/6.1.158/source/scripts/Makefile.build:503: /build/source/dot11ah] Error 2
make[1]: *** [/nix/store/jdjknfmqvlzbnlc71inpja5cd7ji2xl8-linux-6.1.158-dev/lib/modules/6.1.158/source/Makefile:2025: /build/source] Error 2
make[1]: Leaving directory &#x27;/nix/store/jdjknfmqvlzbnlc71inpja5cd7ji2xl8-linux-6.1.158-dev/lib/modules/6.1.158/build&#x27;
make: *** [Makefile:181: all] Error 2</pre>

linuxPackages.morse-driver
<pre> 3419 |                         ((conf-&gt;chandef.chan-&gt;flags &amp; IEEE80211_CHAN_IGNORE) == 0));
      |                                                       ^~~~~~~~~~~~~~~~~~~~~
/nix/store/zy4d9kg031iqn6j4zg1glkazic0a5q84-linux-6.12.60-dev/lib/modules/6.12.60/source/include/asm-generic/bug.h:123:32: note: in definition of macro &#x27;WARN_ON&#x27;
  123 |         int __ret_warn_on = !!(condition);                              \
      |                                ^~~~~~~~~
/build/source/mac.c:3418:17: note: in expansion of macro &#x27;MORSE_WARN_ON&#x27;
 3418 |                 MORSE_WARN_ON(FEATURE_ID_DEFAULT,
      |                 ^~~~~~~~~~~~~
/build/source/mac.c: In function &#x27;morse_mac_ops_config&#x27;:
/build/source/mac.c:3521:43: error: &#x27;IEEE80211_CHAN_IGNORE&#x27; undeclared (first use in this function); did you mean &#x27;IEEE80211_CHAN_NO_HE&#x27;?
 3521 |             ((conf-&gt;chandef.chan-&gt;flags &amp; IEEE80211_CHAN_IGNORE) == 0);
      |                                           ^~~~~~~~~~~~~~~~~~~~~
      |                                           IEEE80211_CHAN_NO_HE
make[3]: *** [/nix/store/zy4d9kg031iqn6j4zg1glkazic0a5q84-linux-6.12.60-dev/lib/modules/6.12.60/source/scripts/Makefile.build:229: /build/source/mac.o] Error 1
make[3]: *** Waiting for unfinished jobs....
make[3]: *** [/nix/store/zy4d9kg031iqn6j4zg1glkazic0a5q84-linux-6.12.60-dev/lib/modules/6.12.60/source/scripts/Makefile.build:478: /build/source/dot11ah] Error 2
make[2]: *** [/nix/store/zy4d9kg031iqn6j4zg1glkazic0a5q84-linux-6.12.60-dev/lib/modules/6.12.60/source/Makefile:1945: /build/source] Error 2
make[1]: *** [/nix/store/zy4d9kg031iqn6j4zg1glkazic0a5q84-linux-6.12.60-dev/lib/modules/6.12.60/source/Makefile:224: __sub-make] Error 2
make[1]: Leaving directory &#x27;/nix/store/zy4d9kg031iqn6j4zg1glkazic0a5q84-linux-6.12.60-dev/lib/modules/6.12.60/build&#x27;
make: *** [Makefile:181: all] Error 2</pre>

linuxKernel.packages.linux_hardened.morse-driver
<pre> 3419 |                         ((conf-&gt;chandef.chan-&gt;flags &amp; IEEE80211_CHAN_IGNORE) == 0));
      |                                                       ^~~~~~~~~~~~~~~~~~~~~
/nix/store/7639j77mqzck7srws3cijxffiymgsk3l-linux-hardened-6.12.56-dev/lib/modules/6.12.56-hardened1/source/include/asm-generic/bug.h:123:32: note: in definition of macro &#x27;WARN_ON&#x27;
  123 |         int __ret_warn_on = !!(condition);                              \
      |                                ^~~~~~~~~
/build/source/mac.c:3418:17: note: in expansion of macro &#x27;MORSE_WARN_ON&#x27;
 3418 |                 MORSE_WARN_ON(FEATURE_ID_DEFAULT,
      |                 ^~~~~~~~~~~~~
/build/source/mac.c: In function &#x27;morse_mac_ops_config&#x27;:
/build/source/mac.c:3521:43: error: &#x27;IEEE80211_CHAN_IGNORE&#x27; undeclared (first use in this function); did you mean &#x27;IEEE80211_CHAN_NO_HE&#x27;?
 3521 |             ((conf-&gt;chandef.chan-&gt;flags &amp; IEEE80211_CHAN_IGNORE) == 0);
      |                                           ^~~~~~~~~~~~~~~~~~~~~
      |                                           IEEE80211_CHAN_NO_HE
make[3]: *** [/nix/store/7639j77mqzck7srws3cijxffiymgsk3l-linux-hardened-6.12.56-dev/lib/modules/6.12.56-hardened1/source/scripts/Makefile.build:229: /build/source/mac.o] Error 1
make[3]: *** Waiting for unfinished jobs....
make[3]: *** [/nix/store/7639j77mqzck7srws3cijxffiymgsk3l-linux-hardened-6.12.56-dev/lib/modules/6.12.56-hardened1/source/scripts/Makefile.build:478: /build/source/dot11ah] Error 2
make[2]: *** [/nix/store/7639j77mqzck7srws3cijxffiymgsk3l-linux-hardened-6.12.56-dev/lib/modules/6.12.56-hardened1/source/Makefile:1945: /build/source] Error 2
make[1]: *** [/nix/store/7639j77mqzck7srws3cijxffiymgsk3l-linux-hardened-6.12.56-dev/lib/modules/6.12.56-hardened1/source/Makefile:224: __sub-make] Error 2
make[1]: Leaving directory &#x27;/nix/store/7639j77mqzck7srws3cijxffiymgsk3l-linux-hardened-6.12.56-dev/lib/modules/6.12.56-hardened1/build&#x27;
make: *** [Makefile:181: all] Error 2</pre>

linuxKernel.packages.linux_6_17.morse-driver
<pre>/nix/store/7xk4587f25ja4v2a834ai0z9sf2ab9hx-linux-6.17.10-dev/lib/modules/6.17.10/source/include/asm-generic/bug.h:123:32: note: in definition of macro &#x27;WARN_ON&#x27;
  123 |         int __ret_warn_on = !!(condition);                              \
      |                                ^~~~~~~~~
mac.c:3418:17: note: in expansion of macro &#x27;MORSE_WARN_ON&#x27;
 3418 |                 MORSE_WARN_ON(FEATURE_ID_DEFAULT,
      |                 ^~~~~~~~~~~~~
mac.c: In function &#x27;morse_mac_ops_config&#x27;:
mac.c:3521:43: error: &#x27;IEEE80211_CHAN_IGNORE&#x27; undeclared (first use in this function); did you mean &#x27;IEEE80211_CHAN_NO_HE&#x27;?
 3521 |             ((conf-&gt;chandef.chan-&gt;flags &amp; IEEE80211_CHAN_IGNORE) == 0);
      |                                           ^~~~~~~~~~~~~~~~~~~~~
      |                                           IEEE80211_CHAN_NO_HE
make[4]: *** [/nix/store/7xk4587f25ja4v2a834ai0z9sf2ab9hx-linux-6.17.10-dev/lib/modules/6.17.10/source/scripts/Makefile.build:287: mac.o] Error 1
make[4]: *** Waiting for unfinished jobs....
make[4]: *** [/nix/store/7xk4587f25ja4v2a834ai0z9sf2ab9hx-linux-6.17.10-dev/lib/modules/6.17.10/source/scripts/Makefile.build:556: dot11ah] Error 2
make[3]: *** [/nix/store/7xk4587f25ja4v2a834ai0z9sf2ab9hx-linux-6.17.10-dev/lib/modules/6.17.10/source/Makefile:2011: .] Error 2
make[2]: *** [/nix/store/7xk4587f25ja4v2a834ai0z9sf2ab9hx-linux-6.17.10-dev/lib/modules/6.17.10/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory &#x27;/build/source&#x27;
make[1]: *** [/nix/store/7xk4587f25ja4v2a834ai0z9sf2ab9hx-linux-6.17.10-dev/lib/modules/6.17.10/source/Makefile:248: __sub-make] Error 2
make[1]: Leaving directory &#x27;/nix/store/7xk4587f25ja4v2a834ai0z9sf2ab9hx-linux-6.17.10-dev/lib/modules/6.17.10/build&#x27;
make: *** [Makefile:181: all] Error 2</pre>

linuxKernel.packages.linux_6_6.morse-driver
<pre> 3419 |                         ((conf-&gt;chandef.chan-&gt;flags &amp; IEEE80211_CHAN_IGNORE) == 0));
      |                                                       ^~~~~~~~~~~~~~~~~~~~~
/nix/store/8sn4hl78vg4bvskyyy56z8pb87dpwmgj-linux-6.6.118-dev/lib/modules/6.6.118/source/include/asm-generic/bug.h:123:32: note: in definition of macro &#x27;WARN_ON&#x27;
  123 |         int __ret_warn_on = !!(condition);                              \
      |                                ^~~~~~~~~
/build/source/mac.c:3418:17: note: in expansion of macro &#x27;MORSE_WARN_ON&#x27;
 3418 |                 MORSE_WARN_ON(FEATURE_ID_DEFAULT,
      |                 ^~~~~~~~~~~~~
/build/source/mac.c: In function &#x27;morse_mac_ops_config&#x27;:
/build/source/mac.c:3521:43: error: &#x27;IEEE80211_CHAN_IGNORE&#x27; undeclared (first use in this function); did you mean &#x27;IEEE80211_CHAN_NO_HE&#x27;?
 3521 |             ((conf-&gt;chandef.chan-&gt;flags &amp; IEEE80211_CHAN_IGNORE) == 0);
      |                                           ^~~~~~~~~~~~~~~~~~~~~
      |                                           IEEE80211_CHAN_NO_HE
make[3]: *** [/nix/store/8sn4hl78vg4bvskyyy56z8pb87dpwmgj-linux-6.6.118-dev/lib/modules/6.6.118/source/scripts/Makefile.build:243: /build/source/mac.o] Error 1
make[3]: *** Waiting for unfinished jobs....
make[3]: *** [/nix/store/8sn4hl78vg4bvskyyy56z8pb87dpwmgj-linux-6.6.118-dev/lib/modules/6.6.118/source/scripts/Makefile.build:480: /build/source/dot11ah] Error 2
make[2]: *** [/nix/store/8sn4hl78vg4bvskyyy56z8pb87dpwmgj-linux-6.6.118-dev/lib/modules/6.6.118/source/Makefile:1924: /build/source] Error 2
make[1]: *** [/nix/store/8sn4hl78vg4bvskyyy56z8pb87dpwmgj-linux-6.6.118-dev/lib/modules/6.6.118/source/Makefile:234: __sub-make] Error 2
make[1]: Leaving directory &#x27;/nix/store/8sn4hl78vg4bvskyyy56z8pb87dpwmgj-linux-6.6.118-dev/lib/modules/6.6.118/build&#x27;
make: *** [Makefile:181: all] Error 2</pre>

linuxPackages_latest.morse-driver
<pre>make[4]: *** Waiting for unfinished jobs....
mac.c:4876:48: error: &#x27;IEEE80211_CHAN_4MHZ&#x27; undeclared (first use in this function); did you mean &#x27;IEEE80211_CHAN_5GHZ&#x27;?
 4876 |             (chan_s1g &amp;&amp; (chan_s1g-&gt;ch.flags &amp; IEEE80211_CHAN_4MHZ)) ? 4 :
      |                                                ^~~~~~~~~~~~~~~~~~~
      |                                                IEEE80211_CHAN_5GHZ
mac.c:4877:48: error: &#x27;IEEE80211_CHAN_2MHZ&#x27; undeclared (first use in this function); did you mean &#x27;IEEE80211_CHAN_2GHZ&#x27;?
 4877 |             (chan_s1g &amp;&amp; (chan_s1g-&gt;ch.flags &amp; IEEE80211_CHAN_2MHZ)) ? 2 :
      |                                                ^~~~~~~~~~~~~~~~~~~
      |                                                IEEE80211_CHAN_2GHZ
mac.c:4878:48: error: &#x27;IEEE80211_CHAN_1MHZ&#x27; undeclared (first use in this function); did you mean &#x27;IEEE80211_CHAN_5GHZ&#x27;?
 4878 |             (chan_s1g &amp;&amp; (chan_s1g-&gt;ch.flags &amp; IEEE80211_CHAN_1MHZ)) ? 1 : -1;
      |                                                ^~~~~~~~~~~~~~~~~~~
      |                                                IEEE80211_CHAN_5GHZ
make[4]: *** [/nix/store/9ysv522kig2zbph964cz4qvzrzxli9wb-linux-6.18-dev/lib/modules/6.18.0/source/scripts/Makefile.build:287: mac.o] Error 1
make[3]: *** [/nix/store/9ysv522kig2zbph964cz4qvzrzxli9wb-linux-6.18-dev/lib/modules/6.18.0/source/Makefile:2010: .] Error 2
make[2]: *** [/nix/store/9ysv522kig2zbph964cz4qvzrzxli9wb-linux-6.18-dev/lib/modules/6.18.0/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory &#x27;/build/source&#x27;
make[1]: *** [/nix/store/9ysv522kig2zbph964cz4qvzrzxli9wb-linux-6.18-dev/lib/modules/6.18.0/source/Makefile:248: __sub-make] Error 2
make[1]: Leaving directory &#x27;/nix/store/9ysv522kig2zbph964cz4qvzrzxli9wb-linux-6.18-dev/lib/modules/6.18.0/build&#x27;
make: *** [Makefile:181: all] Error 2</pre>
