From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-25.11] hid-fanatecff: Init at 0.2.2
Date: Mon, 09 Feb 2026 14:24:51 +0000
Message-ID: <488542.c3872035666@nixpkgs.nixlore.dev>
In-Reply-To: <488542@nixpkgs.nixlore.dev>
References: <488542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488542#issuecomment-3872035666
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 488542`
Commit: [`2afcce156940bcffd0bef4cc546c77596a7584a2`](https://github.com/NixOS/nixpkgs/commit/2afcce156940bcffd0bef4cc546c77596a7584a2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2afcce156940bcffd0bef4cc546c77596a7584a2..pull/488542/head))
Merge: [`104825380f7fc4abb41b2e7f962cedfa275f1b2f`](https://github.com/NixOS/nixpkgs/commit/104825380f7fc4abb41b2e7f962cedfa275f1b2f)

Logs: https://github.com/liberodark/nixpkgs-review-gha/actions/runs/21816450754

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 2 packages failed to build:

- linuxKernel.packages.linux_5_10.hid-fanatecff
- linuxKernel.packages.linux_5_15.hid-fanatecff

  :white_check_mark: 9 packages built:

- linuxKernel.packages.linux_6_1.hid-fanatecff
- linuxPackages.hid-fanatecff (linuxKernel.packages.linux_6_12.hid-fanatecff)
- linuxKernel.packages.linux_hardened.hid-fanatecff (linuxKernel.packages.linux_6_12_hardened.hid-fanatecff)
- linuxPackages_latest.hid-fanatecff (linuxKernel.packages.linux_6_18.hid-fanatecff)
- linuxKernel.packages.linux_6_6.hid-fanatecff
- linuxPackages_lqx.hid-fanatecff (linuxKernel.packages.linux_lqx.hid-fanatecff)
- linuxPackages_xanmod.hid-fanatecff (linuxKernel.packages.linux_xanmod.hid-fanatecff)
- linuxPackages_xanmod_latest.hid-fanatecff (linuxKernel.packages.linux_xanmod_latest.hid-fanatecff, linuxPackages_xanmod_stable.hid-fanatecff)
- linuxPackages_zen.hid-fanatecff (linuxKernel.packages.linux_zen.hid-fanatecff)

---

Error logs: `x86_64-linux`

linuxKernel.packages.linux_5_10.hid-fanatecff
<pre>      |                 ^~~~~~~~~~
/build/source/hid-ftec.c:605:33: error: &#x27;for&#x27; loop initial declarations are only allowed in C99 or C11 mode
  605 |                                 for (size_t i = 0; i &lt; ARRAY_SIZE(drv_data-&gt;client.effects); ++i) {
      |                                 ^~~
/build/source/hid-ftec.c:631:25: error: &#x27;for&#x27; loop initial declarations are only allowed in C99 or C11 mode
  631 |                         for (size_t i = 0; i &lt; ARRAY_SIZE(drv_data-&gt;client.effects); ++i) {
      |                         ^~~
/build/source/hid-ftec.c: In function &#x27;ftec_create_client_hid&#x27;:
/build/source/hid-ftec.c:665:32: warning: assignment discards &#x27;const&#x27; qualifier from pointer target type [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wdiscarded-qualifiers-Wdiscarded-qualifiers8;;]
  665 |         client_hdev-&gt;ll_driver = &amp;ftec_client_ll_driver;
      |                                ^
/build/source/hid-ftec.c: In function &#x27;ftec_input_mapping&#x27;:
/build/source/hid-ftec.c:876:9: warning: ISO C90 forbids mixed declarations and code [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wdeclaration-after-statement-Wdeclaration-after-statement8;;]
  876 |         int button = ((usage-&gt;hid - 1) &amp; HID_USAGE);
      |         ^~~
make[3]: *** [/nix/store/f2vpb8yq1kkdq1ci0qjsn2aarnss1wzv-linux-5.10.249-dev/lib/modules/5.10.249/source/scripts/Makefile.build:286: /build/source/hid-ftec.o] Error 1
make[2]: *** [/nix/store/f2vpb8yq1kkdq1ci0qjsn2aarnss1wzv-linux-5.10.249-dev/lib/modules/5.10.249/source/Makefile:1853: /build/source] Error 2
make[1]: *** [/nix/store/f2vpb8yq1kkdq1ci0qjsn2aarnss1wzv-linux-5.10.249-dev/lib/modules/5.10.249/source/Makefile:192: __sub-make] Error 2
make[1]: Leaving directory &#x27;/nix/store/f2vpb8yq1kkdq1ci0qjsn2aarnss1wzv-linux-5.10.249-dev/lib/modules/5.10.249/build&#x27;
make: *** [Makefile:8: default] Error 2</pre>

linuxKernel.packages.linux_5_15.hid-fanatecff
<pre>  588 |                 get_effect
      |                 ^~~~~~~~~~
/build/source/hid-ftec.c:605:33: error: &#x27;for&#x27; loop initial declarations are only allowed in C99 or C11 mode
  605 |                                 for (size_t i = 0; i &lt; ARRAY_SIZE(drv_data-&gt;client.effects); ++i) {
      |                                 ^~~
/build/source/hid-ftec.c:631:25: error: &#x27;for&#x27; loop initial declarations are only allowed in C99 or C11 mode
  631 |                         for (size_t i = 0; i &lt; ARRAY_SIZE(drv_data-&gt;client.effects); ++i) {
      |                         ^~~
/build/source/hid-ftec.c: In function &#x27;ftec_create_client_hid&#x27;:
/build/source/hid-ftec.c:665:32: warning: assignment discards &#x27;const&#x27; qualifier from pointer target type [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wdiscarded-qualifiers-Wdiscarded-qualifiers8;;]
  665 |         client_hdev-&gt;ll_driver = &amp;ftec_client_ll_driver;
      |                                ^
/build/source/hid-ftec.c: In function &#x27;ftec_input_mapping&#x27;:
/build/source/hid-ftec.c:876:9: warning: ISO C90 forbids mixed declarations and code [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wdeclaration-after-statement-Wdeclaration-after-statement8;;]
  876 |         int button = ((usage-&gt;hid - 1) &amp; HID_USAGE);
      |         ^~~
make[2]: *** [/nix/store/dfias4id3vsbqsbjcrd7v7sp4x24vhs4-linux-5.15.199-dev/lib/modules/5.15.199/source/scripts/Makefile.build:289: /build/source/hid-ftec.o] Error 1
make[1]: *** [/nix/store/dfias4id3vsbqsbjcrd7v7sp4x24vhs4-linux-5.15.199-dev/lib/modules/5.15.199/source/Makefile:1924: /build/source] Error 2
make[1]: Leaving directory &#x27;/nix/store/dfias4id3vsbqsbjcrd7v7sp4x24vhs4-linux-5.15.199-dev/lib/modules/5.15.199/build&#x27;
make: *** [Makefile:8: default] Error 2</pre>

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 2 packages failed to build:

- linuxKernel.packages.linux_5_10.hid-fanatecff
- linuxKernel.packages.linux_5_15.hid-fanatecff

  :white_check_mark: 5 packages built:

- linuxKernel.packages.linux_6_1.hid-fanatecff
- linuxPackages.hid-fanatecff (linuxKernel.packages.linux_6_12.hid-fanatecff)
- linuxKernel.packages.linux_hardened.hid-fanatecff (linuxKernel.packages.linux_6_12_hardened.hid-fanatecff)
- linuxPackages_latest.hid-fanatecff (linuxKernel.packages.linux_6_18.hid-fanatecff)
- linuxKernel.packages.linux_6_6.hid-fanatecff

---

Error logs: `aarch64-linux`

linuxKernel.packages.linux_5_10.hid-fanatecff
<pre>      |                 ^~~~~~~~~~
/build/source/hid-ftec.c:605:33: error: &#x27;for&#x27; loop initial declarations are only allowed in C99 or C11 mode
  605 |                                 for (size_t i = 0; i &lt; ARRAY_SIZE(drv_data-&gt;client.effects); ++i) {
      |                                 ^~~
/build/source/hid-ftec.c:631:25: error: &#x27;for&#x27; loop initial declarations are only allowed in C99 or C11 mode
  631 |                         for (size_t i = 0; i &lt; ARRAY_SIZE(drv_data-&gt;client.effects); ++i) {
      |                         ^~~
/build/source/hid-ftec.c: In function &#x27;ftec_create_client_hid&#x27;:
/build/source/hid-ftec.c:665:32: warning: assignment discards &#x27;const&#x27; qualifier from pointer target type [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wdiscarded-qualifiers-Wdiscarded-qualifiers8;;]
  665 |         client_hdev-&gt;ll_driver = &amp;ftec_client_ll_driver;
      |                                ^
/build/source/hid-ftec.c: In function &#x27;ftec_input_mapping&#x27;:
/build/source/hid-ftec.c:876:9: warning: ISO C90 forbids mixed declarations and code [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wdeclaration-after-statement-Wdeclaration-after-statement8;;]
  876 |         int button = ((usage-&gt;hid - 1) &amp; HID_USAGE);
      |         ^~~
make[3]: *** [/nix/store/x97ijr557g8aq6ycjq622i8229x1wa09-linux-5.10.249-dev/lib/modules/5.10.249/source/scripts/Makefile.build:286: /build/source/hid-ftec.o] Error 1
make[2]: *** [/nix/store/x97ijr557g8aq6ycjq622i8229x1wa09-linux-5.10.249-dev/lib/modules/5.10.249/source/Makefile:1853: /build/source] Error 2
make[1]: *** [/nix/store/x97ijr557g8aq6ycjq622i8229x1wa09-linux-5.10.249-dev/lib/modules/5.10.249/source/Makefile:192: __sub-make] Error 2
make[1]: Leaving directory &#x27;/nix/store/x97ijr557g8aq6ycjq622i8229x1wa09-linux-5.10.249-dev/lib/modules/5.10.249/build&#x27;
make: *** [Makefile:8: default] Error 2</pre>

linuxKernel.packages.linux_5_15.hid-fanatecff
<pre>  588 |                 get_effect
      |                 ^~~~~~~~~~
/build/source/hid-ftec.c:605:33: error: &#x27;for&#x27; loop initial declarations are only allowed in C99 or C11 mode
  605 |                                 for (size_t i = 0; i &lt; ARRAY_SIZE(drv_data-&gt;client.effects); ++i) {
      |                                 ^~~
/build/source/hid-ftec.c:631:25: error: &#x27;for&#x27; loop initial declarations are only allowed in C99 or C11 mode
  631 |                         for (size_t i = 0; i &lt; ARRAY_SIZE(drv_data-&gt;client.effects); ++i) {
      |                         ^~~
/build/source/hid-ftec.c: In function &#x27;ftec_create_client_hid&#x27;:
/build/source/hid-ftec.c:665:32: warning: assignment discards &#x27;const&#x27; qualifier from pointer target type [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wdiscarded-qualifiers-Wdiscarded-qualifiers8;;]
  665 |         client_hdev-&gt;ll_driver = &amp;ftec_client_ll_driver;
      |                                ^
/build/source/hid-ftec.c: In function &#x27;ftec_input_mapping&#x27;:
/build/source/hid-ftec.c:876:9: warning: ISO C90 forbids mixed declarations and code [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wdeclaration-after-statement-Wdeclaration-after-statement8;;]
  876 |         int button = ((usage-&gt;hid - 1) &amp; HID_USAGE);
      |         ^~~
make[2]: *** [/nix/store/p5jsks0bxjdphsgx1pav6zgd1zca9s9a-linux-5.15.199-dev/lib/modules/5.15.199/source/scripts/Makefile.build:289: /build/source/hid-ftec.o] Error 1
make[1]: *** [/nix/store/p5jsks0bxjdphsgx1pav6zgd1zca9s9a-linux-5.15.199-dev/lib/modules/5.15.199/source/Makefile:1924: /build/source] Error 2
make[1]: Leaving directory &#x27;/nix/store/p5jsks0bxjdphsgx1pav6zgd1zca9s9a-linux-5.15.199-dev/lib/modules/5.15.199/build&#x27;
make: *** [Makefile:8: default] Error 2</pre>

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
