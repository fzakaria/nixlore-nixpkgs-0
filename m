From: "vpayno" <vpayno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxPackages.rtl8821cu: install module through modules_install
Date: Fri, 27 Nov 2026 23:46:19 +0000
Message-ID: <588465.c7230396295@nixpkgs.nixlore.dev>
In-Reply-To: <588465@nixpkgs.nixlore.dev>
References: <588465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588465#issuecomment-7230396295
X-GitHub-Login: vpayno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 588465`
Commit: `b2a6ab8fa69efd5a55a4b4246e24d233ee1bd83a`

---
### `x86_64-linux`

  ❌ 5 packages failed to build:

- linuxPackages_zen.rtl8821cu (linuxKernel.packages.linux_zen.rtl8821cu)
- linuxKernel.packages.linux_6_1.rtl8821cu
- linuxKernel.packages.linux_6_6.rtl8821cu
- linuxPackages_latest.rtl8821cu (linuxKernel.packages.linux_7_3.rtl8821cu)
- linuxPackages_xanmod_stable.rtl8821cu (linuxKernel.packages.linux_xanmod_stable.rtl8821cu, linuxPackages_xanmod_latest.rtl8821cu, linuxKernel.packages.linux_xanmod_latest.rtl8821cu)

  ✅ 3 packages built:

- linuxPackages.rtl8821cu (linuxKernel.packages.linux_6_18.rtl8821cu)
- linuxPackages_xanmod.rtl8821cu (linuxKernel.packages.linux_xanmod.rtl8821cu)
- linuxKernel.packages.linux_6_12.rtl8821cu

---
### `aarch64-linux`

  ❌ 3 packages failed to build:

- linuxPackages_latest.rtl8821cu (linuxKernel.packages.linux_7_3.rtl8821cu)
- linuxKernel.packages.linux_6_1.rtl8821cu
- linuxKernel.packages.linux_6_6.rtl8821cu

  ✅ 2 packages built:

- linuxPackages.rtl8821cu (linuxKernel.packages.linux_6_18.rtl8821cu)
- linuxKernel.packages.linux_6_12.rtl8821cu

---

Error logs: `x86_64-linux`

linuxPackages_zen.rtl8821cu
<pre>core/rtw_br_ext.c:1237:41: note: in expansion of macro &#x27;memcpy&#x27;
 1237 |                                         memcpy(skb-&gt;data, tag-&gt;tag_data + MAGIC_CODE_LEN, ETH_ALEN);
      |                                         ^~~~~~
core/rtw_br_ext.c:1237:62: error: &#x27;struct pppoe_tag&#x27; has no member named &#x27;tag_data&#x27;
 1237 |                                         memcpy(skb-&gt;data, tag-&gt;tag_data + MAGIC_CODE_LEN, ETH_ALEN);
      |                                                              ^~
/nix/store/gdw2halw419qsfpmhjh366nm5mx1d64q-linux-zen-7.3.6-dev/lib/modules/7.3.6-zen1/source/include/linux/fortify-string.h:593:30: note: in definition of macro &#x27;__fortify_memcpy_chk&#x27;
  593 |         __underlying_##op(p, q, __copy_size);                           \
      |                              ^
core/rtw_br_ext.c:1237:41: note: in expansion of macro &#x27;memcpy&#x27;
 1237 |                                         memcpy(skb-&gt;data, tag-&gt;tag_data + MAGIC_CODE_LEN, ETH_ALEN);
      |                                         ^~~~~~
make[4]: *** [/nix/store/gdw2halw419qsfpmhjh366nm5mx1d64q-linux-zen-7.3.6-dev/lib/modules/7.3.6-zen1/source/scripts/Makefile.build:290: core/rtw_br_ext.o] Error 1
make[4]: *** Waiting for unfinished jobs....
make[3]: *** [/nix/store/gdw2halw419qsfpmhjh366nm5mx1d64q-linux-zen-7.3.6-dev/lib/modules/7.3.6-zen1/source/Makefile:2233: .] Error 2
make[2]: *** [/nix/store/gdw2halw419qsfpmhjh366nm5mx1d64q-linux-zen-7.3.6-dev/lib/modules/7.3.6-zen1/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory &#x27;/build/source&#x27;
make[1]: *** [/nix/store/gdw2halw419qsfpmhjh366nm5mx1d64q-linux-zen-7.3.6-dev/lib/modules/7.3.6-zen1/source/Makefile:248: __sub-make] Error 2
make[1]: Leaving directory &#x27;/nix/store/gdw2halw419qsfpmhjh366nm5mx1d64q-linux-zen-7.3.6-dev/lib/modules/7.3.6-zen1/build&#x27;
make: *** [Makefile:2501: modules] Error 2</pre>

linuxKernel.packages.linux_6_1.rtl8821cu
<pre>  CC [M]  /build/source/os_dep/linux/wifi_regd.o
  CC [M]  /build/source/os_dep/linux/rtw_android.o
  CC [M]  /build/source/os_dep/linux/rtw_proc.o
  CC [M]  /build/source/os_dep/linux/nlrtw.o
  CC [M]  /build/source/os_dep/linux/rtw_rhashtable.o
/build/source/os_dep/linux/usb_intf.c:340:17: error: &#x27;struct usb_driver&#x27; has no member named &#x27;drvwrap&#x27;
  340 |         .usbdrv.drvwrap.driver.shutdown = rtw_dev_shutdown,
      |                 ^~~~~~~
/build/source/os_dep/linux/usb_intf.c:340:43: error: initialization of &#x27;const char *&#x27; from incompatible pointer type &#x27;void (*)(struct device *)&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wincompatible-pointer-types-Wincompatible-pointer-types8;;]
  340 |         .usbdrv.drvwrap.driver.shutdown = rtw_dev_shutdown,
      |                                           ^~~~~~~~~~~~~~~~
/build/source/os_dep/linux/usb_intf.c:340:43: note: (near initialization for &#x27;usb_drv.usbdrv.name&#x27;)
/build/source/os_dep/linux/usb_intf.c:45:13: note: &#x27;rtw_dev_shutdown&#x27; declared here
   45 | static void rtw_dev_shutdown(struct device *dev)
      |             ^~~~~~~~~~~~~~~~
make[2]: *** [/nix/store/darcvdcxd8nqd56c767ds30hyx9xzis4-linux-6.1.193-dev/lib/modules/6.1.193/source/scripts/Makefile.build:250: /build/source/os_dep/linux/usb_intf.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [/nix/store/darcvdcxd8nqd56c767ds30hyx9xzis4-linux-6.1.193-dev/lib/modules/6.1.193/source/Makefile:2040: /build/source] Error 2
make[1]: Leaving directory &#x27;/nix/store/darcvdcxd8nqd56c767ds30hyx9xzis4-linux-6.1.193-dev/lib/modules/6.1.193/build&#x27;
make: *** [Makefile:2501: modules] Error 2</pre>

linuxKernel.packages.linux_6_6.rtl8821cu
<pre>  CC [M]  /build/source/os_dep/linux/rtw_proc.o
  CC [M]  /build/source/os_dep/linux/nlrtw.o
  CC [M]  /build/source/os_dep/linux/rtw_rhashtable.o
/build/source/os_dep/linux/usb_intf.c:340:17: error: &#x27;struct usb_driver&#x27; has no member named &#x27;drvwrap&#x27;
  340 |         .usbdrv.drvwrap.driver.shutdown = rtw_dev_shutdown,
      |                 ^~~~~~~
/build/source/os_dep/linux/usb_intf.c:340:43: error: initialization of &#x27;const char *&#x27; from incompatible pointer type &#x27;void (*)(struct device *)&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wincompatible-pointer-types-Wincompatible-pointer-types8;;]
  340 |         .usbdrv.drvwrap.driver.shutdown = rtw_dev_shutdown,
      |                                           ^~~~~~~~~~~~~~~~
/build/source/os_dep/linux/usb_intf.c:340:43: note: (near initialization for &#x27;usb_drv.usbdrv.name&#x27;)
/build/source/os_dep/linux/usb_intf.c:45:13: note: &#x27;rtw_dev_shutdown&#x27; declared here
   45 | static void rtw_dev_shutdown(struct device *dev)
      |             ^~~~~~~~~~~~~~~~
  CC [M]  /build/source/hal/hal_intf.o
make[3]: *** [/nix/store/zyz3kz4sigq6nj1hvw892awa7gzpjyv7-linux-6.6.163-dev/lib/modules/6.6.163/source/scripts/Makefile.build:243: /build/source/os_dep/linux/usb_intf.o] Error 1
make[3]: *** Waiting for unfinished jobs....
make[2]: *** [/nix/store/zyz3kz4sigq6nj1hvw892awa7gzpjyv7-linux-6.6.163-dev/lib/modules/6.6.163/source/Makefile:1948: /build/source] Error 2
make[1]: *** [/nix/store/zyz3kz4sigq6nj1hvw892awa7gzpjyv7-linux-6.6.163-dev/lib/modules/6.6.163/source/Makefile:234: __sub-make] Error 2
make[1]: Leaving directory &#x27;/nix/store/zyz3kz4sigq6nj1hvw892awa7gzpjyv7-linux-6.6.163-dev/lib/modules/6.6.163/build&#x27;
make: *** [Makefile:2501: modules] Error 2</pre>

linuxPackages_latest.rtl8821cu
<pre>core/rtw_br_ext.c:1237:41: note: in expansion of macro &#x27;memcpy&#x27;
 1237 |                                         memcpy(skb-&gt;data, tag-&gt;tag_data + MAGIC_CODE_LEN, ETH_ALEN);
      |                                         ^~~~~~
core/rtw_br_ext.c:1237:62: error: &#x27;struct pppoe_tag&#x27; has no member named &#x27;tag_data&#x27;
 1237 |                                         memcpy(skb-&gt;data, tag-&gt;tag_data + MAGIC_CODE_LEN, ETH_ALEN);
      |                                                              ^~
/nix/store/zwxkml91dl9l4d51742999s3vnv09nnn-linux-7.3.6-dev/lib/modules/7.3.6/source/include/linux/fortify-string.h:593:30: note: in definition of macro &#x27;__fortify_memcpy_chk&#x27;
  593 |         __underlying_##op(p, q, __copy_size);                           \
      |                              ^
core/rtw_br_ext.c:1237:41: note: in expansion of macro &#x27;memcpy&#x27;
 1237 |                                         memcpy(skb-&gt;data, tag-&gt;tag_data + MAGIC_CODE_LEN, ETH_ALEN);
      |                                         ^~~~~~
make[4]: *** [/nix/store/zwxkml91dl9l4d51742999s3vnv09nnn-linux-7.3.6-dev/lib/modules/7.3.6/source/scripts/Makefile.build:290: core/rtw_br_ext.o] Error 1
make[4]: *** Waiting for unfinished jobs....
make[3]: *** [/nix/store/zwxkml91dl9l4d51742999s3vnv09nnn-linux-7.3.6-dev/lib/modules/7.3.6/source/Makefile:2230: .] Error 2
make[2]: *** [/nix/store/zwxkml91dl9l4d51742999s3vnv09nnn-linux-7.3.6-dev/lib/modules/7.3.6/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory &#x27;/build/source&#x27;
make[1]: *** [/nix/store/zwxkml91dl9l4d51742999s3vnv09nnn-linux-7.3.6-dev/lib/modules/7.3.6/source/Makefile:248: __sub-make] Error 2
make[1]: Leaving directory &#x27;/nix/store/zwxkml91dl9l4d51742999s3vnv09nnn-linux-7.3.6-dev/lib/modules/7.3.6/build&#x27;
make: *** [Makefile:2501: modules] Error 2</pre>

linuxPackages_xanmod_stable.rtl8821cu
<pre> 1237 |                                         memcpy(skb-&gt;data, tag-&gt;tag_data + MAGIC_CODE_LEN, ETH_ALEN);
      |                                         ^~~~~~
core/rtw_br_ext.c:1237:62: error: &#x27;struct pppoe_tag&#x27; has no member named &#x27;tag_data&#x27;
 1237 |                                         memcpy(skb-&gt;data, tag-&gt;tag_data + MAGIC_CODE_LEN, ETH_ALEN);
      |                                                              ^~
/nix/store/yf4ia9gy0qd60xa79brzla5pd0lwfrxs-linux-xanmod-7.3.6-dev/lib/modules/7.3.6-xanmod1/source/include/linux/fortify-string.h:593:30: note: in definition of macro &#x27;__fortify_memcpy_chk&#x27;
  593 |         __underlying_##op(p, q, __copy_size);                           \
      |                              ^
core/rtw_br_ext.c:1237:41: note: in expansion of macro &#x27;memcpy&#x27;
 1237 |                                         memcpy(skb-&gt;data, tag-&gt;tag_data + MAGIC_CODE_LEN, ETH_ALEN);
      |                                         ^~~~~~
  CC [M]  core/rtw_ft.o
make[4]: *** [/nix/store/yf4ia9gy0qd60xa79brzla5pd0lwfrxs-linux-xanmod-7.3.6-dev/lib/modules/7.3.6-xanmod1/source/scripts/Makefile.build:290: core/rtw_br_ext.o] Error 1
make[4]: *** Waiting for unfinished jobs....
make[3]: *** [/nix/store/yf4ia9gy0qd60xa79brzla5pd0lwfrxs-linux-xanmod-7.3.6-dev/lib/modules/7.3.6-xanmod1/source/Makefile:2243: .] Error 2
make[2]: *** [/nix/store/yf4ia9gy0qd60xa79brzla5pd0lwfrxs-linux-xanmod-7.3.6-dev/lib/modules/7.3.6-xanmod1/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory &#x27;/build/source&#x27;
make[1]: *** [/nix/store/yf4ia9gy0qd60xa79brzla5pd0lwfrxs-linux-xanmod-7.3.6-dev/lib/modules/7.3.6-xanmod1/source/Makefile:248: __sub-make] Error 2
make[1]: Leaving directory &#x27;/nix/store/yf4ia9gy0qd60xa79brzla5pd0lwfrxs-linux-xanmod-7.3.6-dev/lib/modules/7.3.6-xanmod1/build&#x27;
make: *** [Makefile:2501: modules] Error 2</pre>

---

Error logs: `aarch64-linux`

linuxPackages_latest.rtl8821cu
<pre> 1237 |                                         memcpy(skb-&gt;data, tag-&gt;tag_data + MAGIC_CODE_LEN, ETH_ALEN);
      |                                         ^~~~~~
core/rtw_br_ext.c:1237:62: error: &#x27;struct pppoe_tag&#x27; has no member named &#x27;tag_data&#x27;
 1237 |                                         memcpy(skb-&gt;data, tag-&gt;tag_data + MAGIC_CODE_LEN, ETH_ALEN);
      |                                                              ^~
/nix/store/lndf79gp8z6mwckhyy1n0ib78nwqrr39-linux-7.3.6-dev/lib/modules/7.3.6/source/include/linux/fortify-string.h:593:30: note: in definition of macro &#x27;__fortify_memcpy_chk&#x27;
  593 |         __underlying_##op(p, q, __copy_size);                           \
      |                              ^
core/rtw_br_ext.c:1237:41: note: in expansion of macro &#x27;memcpy&#x27;
 1237 |                                         memcpy(skb-&gt;data, tag-&gt;tag_data + MAGIC_CODE_LEN, ETH_ALEN);
      |                                         ^~~~~~
  CC [M]  core/rtw_rm.o
make[4]: *** [/nix/store/lndf79gp8z6mwckhyy1n0ib78nwqrr39-linux-7.3.6-dev/lib/modules/7.3.6/source/scripts/Makefile.build:290: core/rtw_br_ext.o] Error 1
make[4]: *** Waiting for unfinished jobs....
make[3]: *** [/nix/store/lndf79gp8z6mwckhyy1n0ib78nwqrr39-linux-7.3.6-dev/lib/modules/7.3.6/source/Makefile:2230: .] Error 2
make[2]: *** [/nix/store/lndf79gp8z6mwckhyy1n0ib78nwqrr39-linux-7.3.6-dev/lib/modules/7.3.6/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory &#x27;/build/source&#x27;
make[1]: *** [/nix/store/lndf79gp8z6mwckhyy1n0ib78nwqrr39-linux-7.3.6-dev/lib/modules/7.3.6/source/Makefile:248: __sub-make] Error 2
make[1]: Leaving directory &#x27;/nix/store/lndf79gp8z6mwckhyy1n0ib78nwqrr39-linux-7.3.6-dev/lib/modules/7.3.6/build&#x27;
make: *** [Makefile:2501: modules] Error 2</pre>

linuxKernel.packages.linux_6_1.rtl8821cu
<pre>  CC [M]  /build/source/os_dep/linux/xmit_linux.o
  CC [M]  /build/source/os_dep/linux/mlme_linux.o
  CC [M]  /build/source/os_dep/linux/recv_linux.o
  CC [M]  /build/source/os_dep/linux/ioctl_cfg80211.o
/build/source/os_dep/linux/usb_intf.c:340:17: error: &#x27;struct usb_driver&#x27; has no member named &#x27;drvwrap&#x27;
  340 |         .usbdrv.drvwrap.driver.shutdown = rtw_dev_shutdown,
      |                 ^~~~~~~
/build/source/os_dep/linux/usb_intf.c:340:43: error: initialization of &#x27;const char *&#x27; from incompatible pointer type &#x27;void (*)(struct device *)&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wincompatible-pointer-types-Wincompatible-pointer-types8;;]
  340 |         .usbdrv.drvwrap.driver.shutdown = rtw_dev_shutdown,
      |                                           ^~~~~~~~~~~~~~~~
/build/source/os_dep/linux/usb_intf.c:340:43: note: (near initialization for &#x27;usb_drv.usbdrv.name&#x27;)
/build/source/os_dep/linux/usb_intf.c:45:13: note: &#x27;rtw_dev_shutdown&#x27; declared here
   45 | static void rtw_dev_shutdown(struct device *dev)
      |             ^~~~~~~~~~~~~~~~
  CC [M]  /build/source/os_dep/linux/rtw_cfgvendor.o
make[2]: *** [/nix/store/3m63pisrz3dfxzrxnyjy5grnsc4l0k9b-linux-6.1.193-dev/lib/modules/6.1.193/source/scripts/Makefile.build:250: /build/source/os_dep/linux/usb_intf.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [/nix/store/3m63pisrz3dfxzrxnyjy5grnsc4l0k9b-linux-6.1.193-dev/lib/modules/6.1.193/source/Makefile:2040: /build/source] Error 2
make[1]: Leaving directory &#x27;/nix/store/3m63pisrz3dfxzrxnyjy5grnsc4l0k9b-linux-6.1.193-dev/lib/modules/6.1.193/build&#x27;
make: *** [Makefile:2501: modules] Error 2</pre>

linuxKernel.packages.linux_6_6.rtl8821cu
<pre>  CC [M]  /build/source/os_dep/linux/recv_linux.o
  CC [M]  /build/source/os_dep/linux/ioctl_cfg80211.o
  CC [M]  /build/source/os_dep/linux/rtw_cfgvendor.o
  CC [M]  /build/source/os_dep/linux/wifi_regd.o
/build/source/os_dep/linux/usb_intf.c:340:17: error: &#x27;struct usb_driver&#x27; has no member named &#x27;drvwrap&#x27;
  340 |         .usbdrv.drvwrap.driver.shutdown = rtw_dev_shutdown,
      |                 ^~~~~~~
/build/source/os_dep/linux/usb_intf.c:340:43: error: initialization of &#x27;const char *&#x27; from incompatible pointer type &#x27;void (*)(struct device *)&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wincompatible-pointer-types-Wincompatible-pointer-types8;;]
  340 |         .usbdrv.drvwrap.driver.shutdown = rtw_dev_shutdown,
      |                                           ^~~~~~~~~~~~~~~~
/build/source/os_dep/linux/usb_intf.c:340:43: note: (near initialization for &#x27;usb_drv.usbdrv.name&#x27;)
/build/source/os_dep/linux/usb_intf.c:45:13: note: &#x27;rtw_dev_shutdown&#x27; declared here
   45 | static void rtw_dev_shutdown(struct device *dev)
      |             ^~~~~~~~~~~~~~~~
make[3]: *** [/nix/store/iyhj6967pynn8242zk9qadn6kn4hdqdi-linux-6.6.163-dev/lib/modules/6.6.163/source/scripts/Makefile.build:243: /build/source/os_dep/linux/usb_intf.o] Error 1
make[3]: *** Waiting for unfinished jobs....
make[2]: *** [/nix/store/iyhj6967pynn8242zk9qadn6kn4hdqdi-linux-6.6.163-dev/lib/modules/6.6.163/source/Makefile:1948: /build/source] Error 2
make[1]: *** [/nix/store/iyhj6967pynn8242zk9qadn6kn4hdqdi-linux-6.6.163-dev/lib/modules/6.6.163/source/Makefile:234: __sub-make] Error 2
make[1]: Leaving directory &#x27;/nix/store/iyhj6967pynn8242zk9qadn6kn4hdqdi-linux-6.6.163-dev/lib/modules/6.6.163/build&#x27;
make: *** [Makefile:2501: modules] Error 2</pre>
