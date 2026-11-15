From: "vpayno" <vpayno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxPackages.rtl8821cu: install module through modules_install
Date: Sun, 15 Nov 2026 04:37:44 +0000
Message-ID: <588465.c6889257521@nixpkgs.nixlore.dev>
In-Reply-To: <588465@nixpkgs.nixlore.dev>
References: <588465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588465#issuecomment-6889257521
X-GitHub-Login: vpayno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 588465`
Commit: `ec622375413ef24c505373e49b46fa898bc5afa8`

---
### `x86_64-linux`

  ❌ 6 packages failed to build:

- linuxKernel.packages.linux_6_1.rtl8821cu
- linuxKernel.packages.linux_6_12.rtl8821cu
- linuxKernel.packages.linux_6_6.rtl8821cu
- linuxPackages_latest.rtl8821cu (linuxKernel.packages.linux_7_3.rtl8821cu)
- linuxPackages_xanmod_latest.rtl8821cu (linuxKernel.packages.linux_xanmod_latest.rtl8821cu, linuxPackages_xanmod_stable.rtl8821cu)
- linuxPackages_zen.rtl8821cu (linuxKernel.packages.linux_zen.rtl8821cu)

  ✅ 2 packages built:

- linuxPackages.rtl8821cu (linuxKernel.packages.linux_6_18.rtl8821cu)
- linuxPackages_xanmod.rtl8821cu (linuxKernel.packages.linux_xanmod.rtl8821cu)

---
### `aarch64-linux`

  ❌ 4 packages failed to build:

- linuxKernel.packages.linux_6_1.rtl8821cu
- linuxKernel.packages.linux_6_12.rtl8821cu
- linuxKernel.packages.linux_6_6.rtl8821cu
- linuxPackages_latest.rtl8821cu (linuxKernel.packages.linux_7_3.rtl8821cu)

  ✅ 1 package built:

- linuxPackages.rtl8821cu (linuxKernel.packages.linux_6_18.rtl8821cu)

---

Error logs: `x86_64-linux`

linuxKernel.packages.linux_6_1.rtl8821cu
<pre>  CC [M]  /build/source/os_dep/linux/wifi_regd.o
  CC [M]  /build/source/os_dep/linux/rtw_android.o
  CC [M]  /build/source/os_dep/linux/rtw_proc.o
  CC [M]  /build/source/os_dep/linux/nlrtw.o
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
  CC [M]  /build/source/os_dep/linux/rtw_rhashtable.o
make[2]: *** [/nix/store/p9hcbs1xlnaxhyk7bbxygq744vrqx0fm-linux-6.1.192-dev/lib/modules/6.1.192/source/scripts/Makefile.build:250: /build/source/os_dep/linux/usb_intf.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [/nix/store/p9hcbs1xlnaxhyk7bbxygq744vrqx0fm-linux-6.1.192-dev/lib/modules/6.1.192/source/Makefile:2040: /build/source] Error 2
make[1]: Leaving directory &#x27;/nix/store/p9hcbs1xlnaxhyk7bbxygq744vrqx0fm-linux-6.1.192-dev/lib/modules/6.1.192/build&#x27;
make: *** [Makefile:2501: modules] Error 2</pre>

linuxKernel.packages.linux_6_12.rtl8821cu
<pre>  CC [M]  /build/source/os_dep/linux/nlrtw.o
  CC [M]  /build/source/os_dep/linux/rtw_rhashtable.o
  CC [M]  /build/source/hal/hal_intf.o
  CC [M]  /build/source/hal/hal_com.o
/build/source/os_dep/linux/ioctl_cfg80211.c:10600:32: error: initialization of &#x27;int (*)(struct wiphy *, struct net_device *, struct cfg80211_chan_def *)&#x27; from incompatible pointer type &#x27;int (*)(struct wiphy *, struct cfg80211_chan_def *)&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wincompatible-pointer-types-Wincompatible-pointer-types8;;]
10600 |         .set_monitor_channel = cfg80211_rtw_set_monitor_channel,
      |                                ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/source/os_dep/linux/ioctl_cfg80211.c:10600:32: note: (near initialization for &#x27;rtw_cfg80211_ops.set_monitor_channel&#x27;)
/build/source/os_dep/linux/ioctl_cfg80211.c:6979:12: note: &#x27;cfg80211_rtw_set_monitor_channel&#x27; declared here
 6979 | static int cfg80211_rtw_set_monitor_channel(struct wiphy *wiphy
      |            ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
  CC [M]  /build/source/hal/hal_com_phycfg.o
  CC [M]  /build/source/hal/hal_phy.o
  CC [M]  /build/source/hal/hal_dm.o
make[3]: *** [/nix/store/30hzkz6xnpwcym0ahw9a769mrxanm0m1-linux-6.12.117-dev/lib/modules/6.12.117/source/scripts/Makefile.build:229: /build/source/os_dep/linux/ioctl_cfg80211.o] Error 1
make[3]: *** Waiting for unfinished jobs....
make[2]: *** [/nix/store/30hzkz6xnpwcym0ahw9a769mrxanm0m1-linux-6.12.117-dev/lib/modules/6.12.117/source/Makefile:1983: /build/source] Error 2
make[1]: *** [/nix/store/30hzkz6xnpwcym0ahw9a769mrxanm0m1-linux-6.12.117-dev/lib/modules/6.12.117/source/Makefile:224: __sub-make] Error 2
make[1]: Leaving directory &#x27;/nix/store/30hzkz6xnpwcym0ahw9a769mrxanm0m1-linux-6.12.117-dev/lib/modules/6.12.117/build&#x27;
make: *** [Makefile:2501: modules] Error 2</pre>

linuxKernel.packages.linux_6_6.rtl8821cu
<pre>  CC [M]  /build/source/os_dep/linux/rtw_proc.o
  CC [M]  /build/source/os_dep/linux/nlrtw.o
  CC [M]  /build/source/os_dep/linux/rtw_rhashtable.o
  CC [M]  /build/source/hal/hal_intf.o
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
make[3]: *** [/nix/store/hw5cmfiwwjib2z45i5ar2y4c3fgb1xm7-linux-6.6.162-dev/lib/modules/6.6.162/source/scripts/Makefile.build:243: /build/source/os_dep/linux/usb_intf.o] Error 1
make[3]: *** Waiting for unfinished jobs....
make[2]: *** [/nix/store/hw5cmfiwwjib2z45i5ar2y4c3fgb1xm7-linux-6.6.162-dev/lib/modules/6.6.162/source/Makefile:1948: /build/source] Error 2
make[1]: *** [/nix/store/hw5cmfiwwjib2z45i5ar2y4c3fgb1xm7-linux-6.6.162-dev/lib/modules/6.6.162/source/Makefile:234: __sub-make] Error 2
make[1]: Leaving directory &#x27;/nix/store/hw5cmfiwwjib2z45i5ar2y4c3fgb1xm7-linux-6.6.162-dev/lib/modules/6.6.162/build&#x27;
make: *** [Makefile:2501: modules] Error 2</pre>

linuxPackages_latest.rtl8821cu
<pre>core/rtw_br_ext.c:1237:41: note: in expansion of macro &#x27;memcpy&#x27;
 1237 |                                         memcpy(skb-&gt;data, tag-&gt;tag_data + MAGIC_CODE_LEN, ETH_ALEN);
      |                                         ^~~~~~
core/rtw_br_ext.c:1237:62: error: &#x27;struct pppoe_tag&#x27; has no member named &#x27;tag_data&#x27;
 1237 |                                         memcpy(skb-&gt;data, tag-&gt;tag_data + MAGIC_CODE_LEN, ETH_ALEN);
      |                                                              ^~
/nix/store/ab1lk2mn87zinp5z9czj222p7sqydg11-linux-7.3.4-dev/lib/modules/7.3.4/source/include/linux/fortify-string.h:595:30: note: in definition of macro &#x27;__fortify_memcpy_chk&#x27;
  595 |         __underlying_##op(p, q, __copy_size);                           \
      |                              ^
core/rtw_br_ext.c:1237:41: note: in expansion of macro &#x27;memcpy&#x27;
 1237 |                                         memcpy(skb-&gt;data, tag-&gt;tag_data + MAGIC_CODE_LEN, ETH_ALEN);
      |                                         ^~~~~~
make[4]: *** [/nix/store/ab1lk2mn87zinp5z9czj222p7sqydg11-linux-7.3.4-dev/lib/modules/7.3.4/source/scripts/Makefile.build:290: core/rtw_br_ext.o] Error 1
make[4]: *** Waiting for unfinished jobs....
make[3]: *** [/nix/store/ab1lk2mn87zinp5z9czj222p7sqydg11-linux-7.3.4-dev/lib/modules/7.3.4/source/Makefile:2229: .] Error 2
make[2]: *** [/nix/store/ab1lk2mn87zinp5z9czj222p7sqydg11-linux-7.3.4-dev/lib/modules/7.3.4/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory &#x27;/build/source&#x27;
make[1]: *** [/nix/store/ab1lk2mn87zinp5z9czj222p7sqydg11-linux-7.3.4-dev/lib/modules/7.3.4/source/Makefile:248: __sub-make] Error 2
make[1]: Leaving directory &#x27;/nix/store/ab1lk2mn87zinp5z9czj222p7sqydg11-linux-7.3.4-dev/lib/modules/7.3.4/build&#x27;
make: *** [Makefile:2501: modules] Error 2</pre>

linuxPackages_xanmod_latest.rtl8821cu
<pre>core/rtw_br_ext.c:1237:41: note: in expansion of macro &#x27;memcpy&#x27;
 1237 |                                         memcpy(skb-&gt;data, tag-&gt;tag_data + MAGIC_CODE_LEN, ETH_ALEN);
      |                                         ^~~~~~
core/rtw_br_ext.c:1237:62: error: &#x27;struct pppoe_tag&#x27; has no member named &#x27;tag_data&#x27;
 1237 |                                         memcpy(skb-&gt;data, tag-&gt;tag_data + MAGIC_CODE_LEN, ETH_ALEN);
      |                                                              ^~
/nix/store/5apdbcz9dzwb6wn3vb8wcp1cwy0468ag-linux-xanmod-7.3.4-dev/lib/modules/7.3.4-xanmod1/source/include/linux/fortify-string.h:595:30: note: in definition of macro &#x27;__fortify_memcpy_chk&#x27;
  595 |         __underlying_##op(p, q, __copy_size);                           \
      |                              ^
core/rtw_br_ext.c:1237:41: note: in expansion of macro &#x27;memcpy&#x27;
 1237 |                                         memcpy(skb-&gt;data, tag-&gt;tag_data + MAGIC_CODE_LEN, ETH_ALEN);
      |                                         ^~~~~~
make[4]: *** [/nix/store/5apdbcz9dzwb6wn3vb8wcp1cwy0468ag-linux-xanmod-7.3.4-dev/lib/modules/7.3.4-xanmod1/source/scripts/Makefile.build:290: core/rtw_br_ext.o] Error 1
make[4]: *** Waiting for unfinished jobs....
make[3]: *** [/nix/store/5apdbcz9dzwb6wn3vb8wcp1cwy0468ag-linux-xanmod-7.3.4-dev/lib/modules/7.3.4-xanmod1/source/Makefile:2242: .] Error 2
make[2]: *** [/nix/store/5apdbcz9dzwb6wn3vb8wcp1cwy0468ag-linux-xanmod-7.3.4-dev/lib/modules/7.3.4-xanmod1/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory &#x27;/build/source&#x27;
make[1]: *** [/nix/store/5apdbcz9dzwb6wn3vb8wcp1cwy0468ag-linux-xanmod-7.3.4-dev/lib/modules/7.3.4-xanmod1/source/Makefile:248: __sub-make] Error 2
make[1]: Leaving directory &#x27;/nix/store/5apdbcz9dzwb6wn3vb8wcp1cwy0468ag-linux-xanmod-7.3.4-dev/lib/modules/7.3.4-xanmod1/build&#x27;
make: *** [Makefile:2501: modules] Error 2</pre>

linuxPackages_zen.rtl8821cu
<pre>core/rtw_br_ext.c:1237:41: note: in expansion of macro &#x27;memcpy&#x27;
 1237 |                                         memcpy(skb-&gt;data, tag-&gt;tag_data + MAGIC_CODE_LEN, ETH_ALEN);
      |                                         ^~~~~~
core/rtw_br_ext.c:1237:62: error: &#x27;struct pppoe_tag&#x27; has no member named &#x27;tag_data&#x27;
 1237 |                                         memcpy(skb-&gt;data, tag-&gt;tag_data + MAGIC_CODE_LEN, ETH_ALEN);
      |                                                              ^~
/nix/store/3wdaf6202mch2d96w0f7ff4rg0qpnfbs-linux-zen-7.3.4-dev/lib/modules/7.3.4-zen2/source/include/linux/fortify-string.h:595:30: note: in definition of macro &#x27;__fortify_memcpy_chk&#x27;
  595 |         __underlying_##op(p, q, __copy_size);                           \
      |                              ^
core/rtw_br_ext.c:1237:41: note: in expansion of macro &#x27;memcpy&#x27;
 1237 |                                         memcpy(skb-&gt;data, tag-&gt;tag_data + MAGIC_CODE_LEN, ETH_ALEN);
      |                                         ^~~~~~
make[4]: *** [/nix/store/3wdaf6202mch2d96w0f7ff4rg0qpnfbs-linux-zen-7.3.4-dev/lib/modules/7.3.4-zen2/source/scripts/Makefile.build:290: core/rtw_br_ext.o] Error 1
make[4]: *** Waiting for unfinished jobs....
make[3]: *** [/nix/store/3wdaf6202mch2d96w0f7ff4rg0qpnfbs-linux-zen-7.3.4-dev/lib/modules/7.3.4-zen2/source/Makefile:2232: .] Error 2
make[2]: *** [/nix/store/3wdaf6202mch2d96w0f7ff4rg0qpnfbs-linux-zen-7.3.4-dev/lib/modules/7.3.4-zen2/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory &#x27;/build/source&#x27;
make[1]: *** [/nix/store/3wdaf6202mch2d96w0f7ff4rg0qpnfbs-linux-zen-7.3.4-dev/lib/modules/7.3.4-zen2/source/Makefile:248: __sub-make] Error 2
make[1]: Leaving directory &#x27;/nix/store/3wdaf6202mch2d96w0f7ff4rg0qpnfbs-linux-zen-7.3.4-dev/lib/modules/7.3.4-zen2/build&#x27;
make: *** [Makefile:2501: modules] Error 2</pre>

---

Error logs: `aarch64-linux`

linuxKernel.packages.linux_6_1.rtl8821cu
<pre>  CC [M]  /build/source/os_dep/linux/ioctl_linux.o
  CC [M]  /build/source/os_dep/linux/xmit_linux.o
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
make[2]: *** [/nix/store/y6c4mab1gvyrvnyhn1zfni9l1qnixqji-linux-6.1.192-dev/lib/modules/6.1.192/source/scripts/Makefile.build:250: /build/source/os_dep/linux/usb_intf.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [/nix/store/y6c4mab1gvyrvnyhn1zfni9l1qnixqji-linux-6.1.192-dev/lib/modules/6.1.192/source/Makefile:2040: /build/source] Error 2
make[1]: Leaving directory &#x27;/nix/store/y6c4mab1gvyrvnyhn1zfni9l1qnixqji-linux-6.1.192-dev/lib/modules/6.1.192/build&#x27;
make: *** [Makefile:2501: modules] Error 2</pre>

linuxKernel.packages.linux_6_12.rtl8821cu
<pre>  CC [M]  /build/source/os_dep/linux/rtw_cfgvendor.o
  CC [M]  /build/source/os_dep/linux/wifi_regd.o
  CC [M]  /build/source/os_dep/linux/rtw_android.o
  CC [M]  /build/source/os_dep/linux/rtw_proc.o
  CC [M]  /build/source/os_dep/linux/nlrtw.o
  CC [M]  /build/source/os_dep/linux/rtw_rhashtable.o
  CC [M]  /build/source/hal/hal_intf.o
/build/source/os_dep/linux/ioctl_cfg80211.c:10600:32: error: initialization of &#x27;int (*)(struct wiphy *, struct net_device *, struct cfg80211_chan_def *)&#x27; from incompatible pointer type &#x27;int (*)(struct wiphy *, struct cfg80211_chan_def *)&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wincompatible-pointer-types-Wincompatible-pointer-types8;;]
10600 |         .set_monitor_channel = cfg80211_rtw_set_monitor_channel,
      |                                ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/source/os_dep/linux/ioctl_cfg80211.c:10600:32: note: (near initialization for &#x27;rtw_cfg80211_ops.set_monitor_channel&#x27;)
/build/source/os_dep/linux/ioctl_cfg80211.c:6979:12: note: &#x27;cfg80211_rtw_set_monitor_channel&#x27; declared here
 6979 | static int cfg80211_rtw_set_monitor_channel(struct wiphy *wiphy
      |            ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
make[3]: *** [/nix/store/n92lyfyg3r1205az453cyzfarsjbpqvv-linux-6.12.117-dev/lib/modules/6.12.117/source/scripts/Makefile.build:229: /build/source/os_dep/linux/ioctl_cfg80211.o] Error 1
make[3]: *** Waiting for unfinished jobs....
make[2]: *** [/nix/store/n92lyfyg3r1205az453cyzfarsjbpqvv-linux-6.12.117-dev/lib/modules/6.12.117/source/Makefile:1983: /build/source] Error 2
make[1]: *** [/nix/store/n92lyfyg3r1205az453cyzfarsjbpqvv-linux-6.12.117-dev/lib/modules/6.12.117/source/Makefile:224: __sub-make] Error 2
make[1]: Leaving directory &#x27;/nix/store/n92lyfyg3r1205az453cyzfarsjbpqvv-linux-6.12.117-dev/lib/modules/6.12.117/build&#x27;
make: *** [Makefile:2501: modules] Error 2</pre>

linuxKernel.packages.linux_6_6.rtl8821cu
<pre>  CC [M]  /build/source/os_dep/linux/ioctl_linux.o
  CC [M]  /build/source/os_dep/linux/xmit_linux.o
  CC [M]  /build/source/os_dep/linux/mlme_linux.o
  CC [M]  /build/source/os_dep/linux/recv_linux.o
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
make[3]: *** [/nix/store/0vvx1h730gvjha7ry412zdh2v3zjmkvi-linux-6.6.162-dev/lib/modules/6.6.162/source/scripts/Makefile.build:243: /build/source/os_dep/linux/usb_intf.o] Error 1
make[3]: *** Waiting for unfinished jobs....
make[2]: *** [/nix/store/0vvx1h730gvjha7ry412zdh2v3zjmkvi-linux-6.6.162-dev/lib/modules/6.6.162/source/Makefile:1948: /build/source] Error 2
make[1]: *** [/nix/store/0vvx1h730gvjha7ry412zdh2v3zjmkvi-linux-6.6.162-dev/lib/modules/6.6.162/source/Makefile:234: __sub-make] Error 2
make[1]: Leaving directory &#x27;/nix/store/0vvx1h730gvjha7ry412zdh2v3zjmkvi-linux-6.6.162-dev/lib/modules/6.6.162/build&#x27;
make: *** [Makefile:2501: modules] Error 2</pre>

linuxPackages_latest.rtl8821cu
<pre>core/rtw_br_ext.c:1237:41: note: in expansion of macro &#x27;memcpy&#x27;
 1237 |                                         memcpy(skb-&gt;data, tag-&gt;tag_data + MAGIC_CODE_LEN, ETH_ALEN);
      |                                         ^~~~~~
core/rtw_br_ext.c:1237:62: error: &#x27;struct pppoe_tag&#x27; has no member named &#x27;tag_data&#x27;
 1237 |                                         memcpy(skb-&gt;data, tag-&gt;tag_data + MAGIC_CODE_LEN, ETH_ALEN);
      |                                                              ^~
/nix/store/0h7l74k7152hka3kxwv158alazsxi8d0-linux-7.3.4-dev/lib/modules/7.3.4/source/include/linux/fortify-string.h:595:30: note: in definition of macro &#x27;__fortify_memcpy_chk&#x27;
  595 |         __underlying_##op(p, q, __copy_size);                           \
      |                              ^
core/rtw_br_ext.c:1237:41: note: in expansion of macro &#x27;memcpy&#x27;
 1237 |                                         memcpy(skb-&gt;data, tag-&gt;tag_data + MAGIC_CODE_LEN, ETH_ALEN);
      |                                         ^~~~~~
make[4]: *** [/nix/store/0h7l74k7152hka3kxwv158alazsxi8d0-linux-7.3.4-dev/lib/modules/7.3.4/source/scripts/Makefile.build:290: core/rtw_br_ext.o] Error 1
make[4]: *** Waiting for unfinished jobs....
make[3]: *** [/nix/store/0h7l74k7152hka3kxwv158alazsxi8d0-linux-7.3.4-dev/lib/modules/7.3.4/source/Makefile:2229: .] Error 2
make[2]: *** [/nix/store/0h7l74k7152hka3kxwv158alazsxi8d0-linux-7.3.4-dev/lib/modules/7.3.4/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory &#x27;/build/source&#x27;
make[1]: *** [/nix/store/0h7l74k7152hka3kxwv158alazsxi8d0-linux-7.3.4-dev/lib/modules/7.3.4/source/Makefile:248: __sub-make] Error 2
make[1]: Leaving directory &#x27;/nix/store/0h7l74k7152hka3kxwv158alazsxi8d0-linux-7.3.4-dev/lib/modules/7.3.4/build&#x27;
make: *** [Makefile:2501: modules] Error 2</pre>
