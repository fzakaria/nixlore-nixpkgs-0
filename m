From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gcc enable-default-pie change breaks at least one exotic cross system
Date: Thu, 09 Oct 2025 02:12:34 +0000
Message-ID: <450146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450146
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Followup to my PR #439314 `gcc: build with --enable-default-pie configure option`.

This breaks cross-compilation with some exotic platforms, such as mmixware.

Bisect log
```
git bisect start
# status: waiting for both good and bad commits
# bad: [ef8cf06ecce404070508c999be8fb9c86fa62b49] libtins: fix cmake 4 compatibility (#449694)
git bisect bad ef8cf06ecce404070508c999be8fb9c86fa62b49
# status: waiting for good commit(s), bad commit known
# good: [8d8db2ff25244cc0a79687561c452ff6be914d2e] Merge master into staging-next
git bisect good 8d8db2ff25244cc0a79687561c452ff6be914d2e
# good: [fc96a54e88c60f095f696a96858fefcdf36fe8ca] Merge master into staging-next
git bisect good fc96a54e88c60f095f696a96858fefcdf36fe8ca
# good: [b4f1f9e3f2d205cc34a2d69dbbb926fd30f52ff4] tfswitch: 1.5.1 -> 1.6.0 (#443600)
git bisect good b4f1f9e3f2d205cc34a2d69dbbb926fd30f52ff4
# good: [2fd51536cc99ade187e605ad79d4fa5d2fd3a0e8] linuxPackages.ecapture: 1.4.1 -> 1.4.2 (#446650)
git bisect good 2fd51536cc99ade187e605ad79d4fa5d2fd3a0e8
# good: [efc39c7711609be26eeea6e1c0bed2b7f3e71cc3] bitcoin-knots: fix bitcoin-qt build (#448831)
git bisect good efc39c7711609be26eeea6e1c0bed2b7f3e71cc3
# bad: [3568cae541843fd38c9c59b5f4f5138cc863e13e] chatterino2: unpin boost (#446410)
git bisect bad 3568cae541843fd38c9c59b5f4f5138cc863e13e
# bad: [3e03b8e865900a97b550bdb55a42a9d4a448c311] libspatialaudio: backport patch for CMake 4
git bisect bad 3e03b8e865900a97b550bdb55a42a9d4a448c311
# bad: [437f622838a43c070b61b18aa695929fee84d2db] tailscale: 1.86.5 -> 1.88.1
git bisect bad 437f622838a43c070b61b18aa695929fee84d2db
# good: [13a2755e051843ec048aa018259ebc6b087d8771] Merge staging-next into staging
git bisect good 13a2755e051843ec048aa018259ebc6b087d8771
# good: [37b26cf940d7d38c1cbc30b71f297edf32c19de8] pcre2: 10.44 -> 10.46 (#438376)
git bisect good 37b26cf940d7d38c1cbc30b71f297edf32c19de8
# good: [d0e71d6bb28f13f18a116b94c96fdb16f3aa6a7e] Merge staging-next into staging
git bisect good d0e71d6bb28f13f18a116b94c96fdb16f3aa6a7e
# bad: [0b9ac6896dc00a5f0e4e8d35ade1fc11032c2ebd] mariadb-connector-c: fix build against gcc15  (#442634)
git bisect bad 0b9ac6896dc00a5f0e4e8d35ade1fc11032c2ebd
# bad: [5e556339838e4221816d734d30c9459e764684c7] Merge remote-tracking branch 'origin/staging-next' into staging
git bisect bad 5e556339838e4221816d734d30c9459e764684c7
# good: [e2c4055c7c1ce3821d7f307b94311b7128d4a7aa] libapparmor: 4.1.1 -> 4.1.2 (#442481)
git bisect good e2c4055c7c1ce3821d7f307b94311b7128d4a7aa
# good: [4a9d5572097e0084061aecd0520c6973081fed34] llvmPackages_{20,21,git}.compiler-rt: no fmv on aarch64 without libc (#409265)
git bisect good 4a9d5572097e0084061aecd0520c6973081fed34
# bad: [411faf46e2c88c284c8ecaee890d61eab4c28f83] gcc: build with --enable-default-pie configure option (#439314)
git bisect bad 411faf46e2c88c284c8ecaee890d61eab4c28f83
# bad: [ccc56d1a79ff2a0f528cecf5e36eb76beaacc8c0] gcc: build with --enable-default-pie configure option
git bisect bad ccc56d1a79ff2a0f528cecf5e36eb76beaacc8c0
# first bad commit: [ccc56d1a79ff2a0f528cecf5e36eb76beaacc8c0] gcc: build with --enable-default-pie configure option
```
```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/3x7dwzq014bblazs7kq20p9hyzz0qh8g-hello-2.10.tar.gz
source root is hello-2.10
setting SOURCE_DATE_EPOCH to timestamp 1416139241 of file "hello-2.10/ChangeLog"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Updating Autotools / GNU config script to a newer upstream version: ./build-aux/config.sub
Updating Autotools / GNU config script to a newer upstream version: ./build-aux/config.guess
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Updating Autotools / GNU config script to a newer upstream version: ./build-aux/config.sub
Updating Autotools / GNU config script to a newer upstream version: ./build-aux/config.guess
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
patching script interpreter paths in ./configure
./configure: interpreter directive changed from "#! /bin/sh" to "/nix/store/imsax9b5vcfk8a54r2a5bxdzgyaqzarm-bash-5.3p3/bin/sh"
configure flags: --disable-dependency-tracking --prefix=/nix/store/wcli59d38i6vj1hin44xb51rp0q732lp-hello-mmix-unknown-mmixware-2.10 --build=x86_64-unknown-linux-gnu --host=mmix-unknown-mmixware
checking for a BSD-compatible install... /nix/store/k658hb3gj596h63r45jlr7i9spi4pq64-coreutils-9.7/bin/install -c
checking whether build environment is sane... yes
checking for mmix-unknown-mmixware-strip... mmix-unknown-mmixware-strip
checking for a thread-safe mkdir -p... /nix/store/k658hb3gj596h63r45jlr7i9spi4pq64-coreutils-9.7/bin/mkdir -p
checking for gawk... gawk
checking whether make sets $(MAKE)... yes
checking whether make supports nested variables... yes
checking for mmix-unknown-mmixware-gcc... mmix-unknown-mmixware-gcc
checking whether the C compiler works... no
configure: error: in `/build/hello-2.10':
configure: error: C compiler cannot create executables
See `config.log' for more details
```
_Bug report originally posted by @siraben in https://github.com/NixOS/nixpkgs/issues/439314#issuecomment-3383689311_

---
GitHub: https://github.com/NixOS/nixpkgs/issues/450146
