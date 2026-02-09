From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.universal-pidff: add broken build targets
Date: Mon, 09 Feb 2026 14:16:26 +0000
Message-ID: <488572.c3871986614@nixpkgs.nixlore.dev>
In-Reply-To: <488572@nixpkgs.nixlore.dev>
References: <488572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488572#issuecomment-3871986614
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 488572`
Commit: [`997e7067516acceb23f340a27cfad2371ece8004`](https://github.com/NixOS/nixpkgs/commit/997e7067516acceb23f340a27cfad2371ece8004) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/997e7067516acceb23f340a27cfad2371ece8004..pull/488572/head))
Merge: [`c4b671fb064bba5fa89ba68dcc5bfd262f76e566`](https://github.com/NixOS/nixpkgs/commit/c4b671fb064bba5fa89ba68dcc5bfd262f76e566)

Logs: https://github.com/liberodark/nixpkgs-review-gha/actions/runs/21816446579

---
### `x86_64-linux`

  :white_check_mark: 9 packages built:

- linuxKernel.packages.linux_6_1.universal-pidff
- linuxPackages.universal-pidff (linuxKernel.packages.linux_6_12.universal-pidff)
- linuxKernel.packages.linux_hardened.universal-pidff (linuxKernel.packages.linux_6_12_hardened.universal-pidff)
- linuxPackages_latest.universal-pidff (linuxKernel.packages.linux_6_18.universal-pidff)
- linuxKernel.packages.linux_6_6.universal-pidff
- linuxPackages_lqx.universal-pidff (linuxKernel.packages.linux_lqx.universal-pidff)
- linuxPackages_xanmod.universal-pidff (linuxKernel.packages.linux_xanmod.universal-pidff)
- linuxPackages_xanmod_latest.universal-pidff (linuxKernel.packages.linux_xanmod_latest.universal-pidff, linuxPackages_xanmod_stable.universal-pidff)
- linuxPackages_zen.universal-pidff (linuxKernel.packages.linux_zen.universal-pidff)

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- linuxKernel.packages.linux_6_1.universal-pidff
- linuxKernel.packages.linux_6_6.universal-pidff

  :white_check_mark: 3 packages built:

- linuxPackages.universal-pidff (linuxKernel.packages.linux_6_12.universal-pidff)
- linuxKernel.packages.linux_hardened.universal-pidff (linuxKernel.packages.linux_6_12_hardened.universal-pidff)
- linuxPackages_latest.universal-pidff (linuxKernel.packages.linux_6_18.universal-pidff)

---

Error logs: `aarch64-linux`

linuxKernel.packages.linux_6_1.universal-pidff
<pre>      |                ^~~~
/nix/store/8mr3agmwh0cgyvljg5m6y4lk9wdbxh5k-linux-6.1.162-dev/lib/modules/6.1.162/source/include/linux/hid.h:1202:24: note: in expansion of macro &#x27;NULL&#x27;
 1202 | #define hid_pidff_init NULL
      |                        ^~~~
/build/source/hid-pidff.c:1623:5: note: in expansion of macro &#x27;hid_pidff_init&#x27;
 1623 | int hid_pidff_init(struct hid_device *hid)
      |     ^~~~~~~~~~~~~~
/nix/store/8mr3agmwh0cgyvljg5m6y4lk9wdbxh5k-linux-6.1.162-dev/lib/modules/6.1.162/source/include/linux/stddef.h:8:23: error: expected &#x27;)&#x27; before numeric constant
    8 | #define NULL ((void *)0)
      |                       ^
/nix/store/8mr3agmwh0cgyvljg5m6y4lk9wdbxh5k-linux-6.1.162-dev/lib/modules/6.1.162/source/include/linux/hid.h:1202:24: note: in expansion of macro &#x27;NULL&#x27;
 1202 | #define hid_pidff_init NULL
      |                        ^~~~
/build/source/hid-pidff.c:1623:5: note: in expansion of macro &#x27;hid_pidff_init&#x27;
 1623 | int hid_pidff_init(struct hid_device *hid)
      |     ^~~~~~~~~~~~~~
make[2]: *** [/nix/store/8mr3agmwh0cgyvljg5m6y4lk9wdbxh5k-linux-6.1.162-dev/lib/modules/6.1.162/source/scripts/Makefile.build:250: /build/source/hid-pidff.o] Error 1
make[1]: *** [/nix/store/8mr3agmwh0cgyvljg5m6y4lk9wdbxh5k-linux-6.1.162-dev/lib/modules/6.1.162/source/Makefile:2025: /build/source] Error 2
make[1]: Leaving directory &#x27;/nix/store/8mr3agmwh0cgyvljg5m6y4lk9wdbxh5k-linux-6.1.162-dev/lib/modules/6.1.162/build&#x27;
make: *** [Makefile:7: default] Error 2</pre>

linuxKernel.packages.linux_6_6.universal-pidff
<pre>/build/source/hid-pidff.c:979:13: warning: &#x27;pidff_set_gain&#x27; defined but not used [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-function-Wunused-function8;;]
  979 | static void pidff_set_gain(struct input_dev *dev, u16 gain)
      |             ^~~~~~~~~~~~~~
/build/source/hid-pidff.c:915:12: warning: &#x27;pidff_upload_effect&#x27; defined but not used [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-function-Wunused-function8;;]
  915 | static int pidff_upload_effect(struct input_dev *dev, struct ff_effect *new,
      |            ^~~~~~~~~~~~~~~~~~~
/build/source/hid-pidff.c:881:12: warning: &#x27;pidff_erase_effect&#x27; defined but not used [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-function-Wunused-function8;;]
  881 | static int pidff_erase_effect(struct input_dev *dev, int effect_id)
      |            ^~~~~~~~~~~~~~~~~~
/build/source/hid-pidff.c:852:12: warning: &#x27;pidff_playback&#x27; defined but not used [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-function-Wunused-function8;;]
  852 | static int pidff_playback(struct input_dev *dev, int effect_id, int value)
      |            ^~~~~~~~~~~~~~
/build/source/hid-pidff.c:751:13: warning: &#x27;pidff_fetch_pool&#x27; defined but not used [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-function-Wunused-function8;;]
  751 | static void pidff_fetch_pool(struct pidff_device *pidff)
      |             ^~~~~~~~~~~~~~~~
make[3]: *** [/nix/store/4dcb0k228yihhf1zyicck0c750rm29zr-linux-6.6.123-dev/lib/modules/6.6.123/source/scripts/Makefile.build:243: /build/source/hid-pidff.o] Error 1
make[2]: *** [/nix/store/4dcb0k228yihhf1zyicck0c750rm29zr-linux-6.6.123-dev/lib/modules/6.6.123/source/Makefile:1924: /build/source] Error 2
make[1]: *** [/nix/store/4dcb0k228yihhf1zyicck0c750rm29zr-linux-6.6.123-dev/lib/modules/6.6.123/source/Makefile:234: __sub-make] Error 2
make[1]: Leaving directory &#x27;/nix/store/4dcb0k228yihhf1zyicck0c750rm29zr-linux-6.6.123-dev/lib/modules/6.6.123/build&#x27;
make: *** [Makefile:7: default] Error 2</pre>

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
