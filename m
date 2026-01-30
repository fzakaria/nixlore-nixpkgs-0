From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patchutils: enable and fix strictDeps
Date: Fri, 30 Jan 2026 22:09:55 +0000
Message-ID: <485444.c3826015241@nixpkgs.nixlore.dev>
In-Reply-To: <485444@nixpkgs.nixlore.dev>
References: <485444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485444#issuecomment-3826015241
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 485444`
Commit: `37c4a333546f795fa9e82250122348d9a13b7b07`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- linuxKernel.packages.linux_6_6.tbs
- tests.fetchpatch2.hunks

  :white_check_mark: 58 packages built:

- linuxKernel.packages.linux_5_10.tbs
- linuxKernel.packages.linux_5_15.tbs
- linuxKernel.packages.linux_6_1.tbs
- linuxPackages.tbs (linuxKernel.packages.linux_6_12.tbs)
- linuxKernel.packages.linux_hardened.tbs (linuxKernel.packages.linux_6_12_hardened.tbs)
- linuxPackages_xanmod.tbs (linuxKernel.packages.linux_xanmod.tbs)
- patchutils
- patchutils_0_3_3
- patchutils_0_4_2
- tests.fetchFirefoxAddon.simple (tests.fetchFirefoxAddon.overridden-source)
- tests.fetchFromBitbucket.withEncodedWhitespaceGit
- tests.fetchFromGitHub.describe-tag
- tests.fetchFromGitHub.fetchTags
- tests.fetchFromGitHub.leave-git
- tests.fetchFromGitHub.rootDir
- tests.fetchFromGitHub.sparseCheckout
- tests.fetchFromGitHub.sparseCheckoutNonConeMode
- tests.fetchFromGitHub.submodule-deep
- tests.fetchFromGitHub.submodule-leave-git
- tests.fetchFromGitHub.submodule-leave-git-deep
- tests.fetchFromGitHub.submodule-simple
- tests.fetchgit.collect-rev
- tests.fetchgit.describe-tag
- tests.fetchgit.dumb-http-signed-tag
- tests.fetchgit.fetchTags
- tests.fetchgit.leave-git
- tests.fetchgit.prefetch-git-no-add-path
- tests.fetchgit.rootDir
- tests.fetchgit.simple
- tests.fetchgit.simple-tag
- tests.fetchgit.sparseCheckout
- tests.fetchgit.sparseCheckoutNonConeMode
- tests.fetchgit.submodule-deep
- tests.fetchgit.submodule-leave-git
- tests.fetchgit.submodule-leave-git-deep
- tests.fetchgit.submodule-revision-count
- tests.fetchgit.submodule-simple
- tests.fetchgit.withGitConfig
- tests.fetchpatch.decode
- tests.fetchpatch.fileWithApostrophe
- tests.fetchpatch.fileWithSpace
- tests.fetchpatch.full
- tests.fetchpatch.hunks
- tests.fetchpatch.relative
- tests.fetchpatch.simple
- tests.fetchpatch2.decode
- tests.fetchpatch2.fileWithApostrophe
- tests.fetchpatch2.fileWithSpace
- tests.fetchpatch2.full
- tests.fetchpatch2.relative
- tests.fetchpatch2.simple
- tests.fetchurl.flag-appending-netrcPhase-curlOpts
- tests.fetchurl.flag-appending-netrcPhase-curlOptsList
- tests.fetchurl.header
- tests.haskell.cabalSdist.assumptionLocalHasDirectReference
- tests.haskell.cabalSdist.localHasNoDirectReference
- tests.prefer-remote-fetch.fetchgit
- tests.testers.runCommand.bork

---

Error logs: `x86_64-linux`

linuxKernel.packages.linux_6_6.tbs
<pre>  CC [M]  /build/media_build/v4l/ar0521.o
  CC [M]  /build/media_build/v4l/bt819.o
  CC [M]  /build/media_build/v4l/bt856.o
  CC [M]  /build/media_build/v4l/bt866.o
  CC [M]  /build/media_build/v4l/ccs-core.o
/build/media_build/v4l/ccs-core.c: In function &#x27;ccs_set_ctrl&#x27;:
/build/media_build/v4l/ccs-core.c:668:21: error: too many arguments to function &#x27;pm_runtime_get_if_active&#x27;; expected 1, have 2
  668 |         pm_status = pm_runtime_get_if_active(&amp;client-&gt;dev, true);
      |                     ^~~~~~~~~~~~~~~~~~~~~~~~               ~~~~
In file included from /build/media_build/v4l/ccs-core.c:22:
/nix/store/namk8aw9iw6s9jdbpd6x3pq8cfiyajr2-linux-6.6.122-dev/lib/modules/6.6.122/source/include/linux/pm_runtime.h:76:12: note: declared here
   76 | extern int pm_runtime_get_if_active(struct device *dev);
      |            ^~~~~~~~~~~~~~~~~~~~~~~~
make[4]: *** [/nix/store/namk8aw9iw6s9jdbpd6x3pq8cfiyajr2-linux-6.6.122-dev/lib/modules/6.6.122/source/scripts/Makefile.build:243: /build/media_build/v4l/ccs-core.o] Error 1
make[3]: *** [/nix/store/namk8aw9iw6s9jdbpd6x3pq8cfiyajr2-linux-6.6.122-dev/lib/modules/6.6.122/source/Makefile:1924: /build/media_build/v4l] Error 2
make[2]: *** [/nix/store/namk8aw9iw6s9jdbpd6x3pq8cfiyajr2-linux-6.6.122-dev/lib/modules/6.6.122/source/Makefile:234: __sub-make] Error 2
make[2]: Leaving directory &#x27;/nix/store/namk8aw9iw6s9jdbpd6x3pq8cfiyajr2-linux-6.6.122-dev/lib/modules/6.6.122/build&#x27;
make[1]: *** [Makefile:53: default] Error 2
make[1]: Leaving directory &#x27;/build/media_build/v4l&#x27;
make: *** [Makefile:26: all] Error 2</pre>
