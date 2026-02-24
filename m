From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] drbd driver: 9.2.15 -> 9.2.16
Date: Tue, 24 Feb 2026 19:26:23 +0000
Message-ID: <469711.r3850083781@nixpkgs.nixlore.dev>
In-Reply-To: <469711@nixpkgs.nixlore.dev>
References: <469711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469711#pullrequestreview-3850083781
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> **Before merging, ensure that this backport is [acceptable for the release](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#changes-acceptable-for-releases).**

At the moment, [the “Changes acceptable for releases” section of `CONTRIBUTING.md` says:](https://github.com/NixOS/nixpkgs/blob/7e4e3e5dabc2b2370adaa03393340932b8a65a9e/CONTRIBUTING.md#changes-acceptable-for-releases)

> The release branches should generally only receive backwards-compatible changes, both for the Nix expressions and derivations.
> Here are some examples of changes that are okay to backport:
> - ✔️ New packages, modules and functions
> - ✔️ Security fixes
> - ✔️ Package version updates
>   - ✔️ Patch versions with fixes
>   - ✔️ Minor versions with new functionality, but no breaking changes

Looking at [the changelog for version 9.2.16 of the DRBD kernel module](https://github.com/LINBIT/drbd/blob/3a0f974085c481737e13fb39f03ccd85b63eb7df/ChangeLog#L5-L18), it looks like this update adds a few bug fixes as well as support for more Linux kernel versions (which would be a feature, I guess). That means that the changes in this pull request are acceptable for backporting.

Unfortunately, this pull request introduces a bug. I tried building `linuxPackages_latest.drbd` using 5512400d6b9a871fbc6198bf3cff1ed3f0424591 (the tip of the `release-25.11` branch, at the moment), and it told me that the package was marked as broken. I then tried to build the package anyway despite the fact that it was marked as broken. `linuxPackages_latest.drbd` failed to build which indicates that it is correctly marked as broken in the `release-25.11` branch at the moment. After that, I tried building `linuxPackages_latest.drbd` using the commit from this pull request. The version of `linuxPackages_latest.drbd` from this pull request is not marked as broken and does indeed build successfully. Unfortunately, when you merge this pull request into the `release-25.11` branch, and then try to do the same thing, `linuxPackages_latest.drbd` fails to build. So merging this pull request will introduce a bug into the `release-25.11` branch.

That being said, the bug that merging this pull request would introduce into the `release-25.11` branch [already exists in the `master` branch at the moment](https://github.com/NixOS/nixpkgs/issues/493749). Also, the bug itself isn’t too bad (the package fails to build either way), and it would kind of suck to force the author of this PR to deal with a bug that wouldn’t have existed if someone had reviewed this pull request sooner. With all of that in mind, my recommendation is to merge this pull request as-is, even though doing so would introduce a bug. After that, the bug could be fixed in the `master` branch (perhaps by simply marking the package as broken), and then the fix could be backported to the `release-25.11` branch.

If others do not this that that’s a good idea, then my second recommendation would be to fix the bug in the `master` branch, and then create a single pull request that manually backports both the 9.2.16 update and the bug fix.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 469711 --additional-package linuxKernel.packages.linux_5_15.drbd.tests --additional-package linuxKernel.packages.linux_6_18.drbd.tests --additional-package linuxKernel.packages.linux_6_6.drbd.tests --additional-package linuxKernel.packages.linux_6_1.drbd.tests --additional-package linuxPackages_lqx.drbd.tests --additional-package linuxPackages_xanmod.drbd.tests --additional-package inuxPackages_xanmod_latest.drbd.tests --additional-package linuxPackages_latest.drbd.tests --additional-package linuxPackages_zen.drbd.tests --additional-package linuxPackages.drbd.tests --additional-package linuxKernel.packages.linux_hardened.drbd.tests`
Commit: `33deac1e7c294596f316649d2ad81cffac7b086a`

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- inuxPackages_xanmod_latest.drbd.tests
- linuxKernel.packages.linux_6_17.drbd

  :x: 1 package failed to build:

- linuxPackages_latest.drbd

  :white_check_mark: 11 packages built:

- linuxKernel.packages.linux_5_15.drbd
- linuxPackages.drbd.tests.drbd-driver (linuxKernel.packages.linux_6_1.drbd.tests.drbd-driver, linuxPackages_latest.drbd.tests.drbd-driver, linuxPackages_lqx.drbd.tests.drbd-driver, linuxPackages_xanmod.drbd.tests.drbd-driver, linuxPackages_zen.drbd.tests.drbd-driver)
- linuxKernel.packages.linux_6_1.drbd
- linuxPackages.drbd (linuxKernel.packages.linux_6_12.drbd)
- linuxKernel.packages.linux_hardened.drbd (linuxKernel.packages.linux_6_12_hardened.drbd)
- linuxKernel.packages.linux_6_18.drbd
- linuxKernel.packages.linux_6_6.drbd
- linuxPackages_lqx.drbd (linuxKernel.packages.linux_lqx.drbd)
- linuxPackages_xanmod.drbd (linuxKernel.packages.linux_xanmod.drbd)
- linuxPackages_xanmod_latest.drbd (linuxKernel.packages.linux_xanmod_latest.drbd, linuxPackages_xanmod_stable.drbd)
- linuxPackages_zen.drbd (linuxKernel.packages.linux_zen.drbd)

---

Error logs: `x86_64-linux`

linuxPackages_latest.drbd
<pre>drbd_transport_tcp.c:498:41: note: expected &#x27;struct sockaddr_unsized *&#x27; but argument is of type &#x27;struct sockaddr *&#x27;
drbd_transport_tcp.c:505:44: error: passing argument 2 of &#x27;socket-&gt;ops-&gt;connect&#x27; from incompatible pointer type [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wincompatible-pointer-types-Wincompatible-pointer-types8;;]
  505 |         what = &quot;connect&quot;;
      |                                            ^
      |                                            |
      |                                            struct sockaddr *
drbd_transport_tcp.c:505:44: note: expected &#x27;struct sockaddr_unsized *&#x27; but argument is of type &#x27;struct sockaddr *&#x27;
drbd_transport_tcp.c: In function &#x27;dtt_init_listener&#x27;:
drbd_transport_tcp.c:1033:38: error: passing argument 2 of &#x27;s_listen-&gt;ops-&gt;bind&#x27; from incompatible pointer type [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wincompatible-pointer-types-Wincompatible-pointer-types8;;]
 1033 |
      |                                      ^
      |                                      |
      |                                      struct sockaddr *
drbd_transport_tcp.c:1033:38: note: expected &#x27;struct sockaddr_unsized *&#x27; but argument is of type &#x27;struct sockaddr *&#x27;
make[4]: *** [/nix/store/65bdk9y65zyi3rq44xj5k5rsr7x7i7np-linux-6.19.3-dev/lib/modules/6.19.3/source/scripts/Makefile.build:289: drbd_transport_tcp.o] Error 1
make[3]: *** [/nix/store/65bdk9y65zyi3rq44xj5k5rsr7x7i7np-linux-6.1.3-dev/lib/modules/6.19.3/source/Makefile:2055: .] Error 2
make[2]: *** [/nix/store/65bdk9y65zyi3rq44xj5k5rsr7x7i7np-linux-6.19.3-dev/lib/modules/6.19.3/source/Makefile:248: __sub-make] Error 2
make[1]: *** [Makefile:248: kbuild] Error 2
make[1]: Leaving directory &#x27;/build/drbd-9.2.16/drbd&#x27;
make: *** [Makefile:131: module] Error 2</pre>

Reviewed-by: Jayman2000 <Jayman2000@users.noreply.github.com>
