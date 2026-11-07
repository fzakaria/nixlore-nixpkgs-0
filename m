From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rpm: 4.20.1 -> 6.1.0
Date: Sat, 07 Nov 2026 19:06:38 +0000
Message-ID: <584642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584642
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes:
https://rpm.org/releases/6.1.0
https://rpm.org/releases/6.0.0

The Darwin patch should not be needed anymore, upstream code now uses sigaction() instead of signal().

Took the opportunity to build directly from the sources instead of intermediary tarball.

Fixes #526344 (CVE-2026-44604)
Fixes #549784 (CVE-2026-44605)

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

Build failures are unrelated to this change.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 584642`
Commit: `0f604edf4a83d622d6542c2c72948fe8a58c2916`

---
### `aarch64-linux`

  ⏩ 3 packages blacklisted:

- tests.writers.data.json
- tests.writers.data.toml
- tests.writers.data.yaml

  ❌ 2 packages failed to build:

- dnf5
- epson-201106w

  ✅ 102 packages built:

- apkg
- bfscripts
- clair
- collectl
- createrepo_c
- dell-530cdn
- diffoscope
- diffoscopeMinimal
- dnf-plugins-core (python314Packages.dnf-plugins-core)
- dnf4
- doodle
- dsseries
- dtrx
- durdraw
- epkowa
- epm
- epson-201401w
- epson-202101w
- fastfetch
- fastfetch-unwrapped
- fedpkg
- fetch
- flatpak-builder
- git-buildpackage
- gnunet
- gnunet-messenger-cli
- hydra
- libdnf (python314Packages.libdnf)
- libextractor
- libgnunetchat
- libmamba
- libmodulemd (python314Packages.libmodulemd)
- libsolv
- mamba-cpp
- microdnf
- micromamba
- openscap
- perlPackages.RPM2 (perl5Packages.RPM2)
- postscript-lexmark
- pyprojectize
- python313Packages.conda
- python313Packages.conda-libmamba-solver
- python313Packages.dnf-plugins-core
- python313Packages.dnf4
- python313Packages.libdnf
- python313Packages.libmambapy
- python313Packages.libmodulemd
- python313Packages.osc
- python313Packages.rpkg
- python313Packages.rpm
- python313Packages.specfile
- python314Packages.conda
- python314Packages.conda-libmamba-solver
- python314Packages.dnf4
- python314Packages.libmambapy
- python314Packages.osc
- python314Packages.rpkg
- rpm (python314Packages.rpm)
- python314Packages.specfile
- rpm-ostree
- rpmextract
- scap-security-guide
- storcli
- storcli2
- taler-challenger
- taler-exchange
- taler-mdb
- taler-merchant
- taler-sync
- taler-twister
- tdnf
- tests.dotnet.final-attrs.check-output
- tests.dotnet.final-attrs.output-matches-const
- tests.dotnet.final-attrs.override-has-no-effect
- tests.dotnet.final-attrs.override-modifies-output
- tests.dotnet.structured-attrs.check-output
- tests.dotnet.use-dotnet-from-env.fallback
- tests.dotnet.use-dotnet-from-env.use-dotnet-path-env
- tests.dotnet.use-dotnet-from-env.use-dotnet-root-env
- tests.replaceVars.replaceVars.succeeds
- tests.replaceVars.replaceVars.succeeds-with-exemption
- tests.replaceVars.replaceVarsWith.succeeds
- tests.replaceVars.replaceVarsWith.succeeds-with-exemption
- tests.substitute.legacySingleArg
- tests.substitute.legacySingleReplace
- tests.substitute.legacyString
- tests.substitute.legacyVar
- tests.substitute.substitutions
- tests.testers.testEqualContents.emptyFileAndDir
- tests.testers.testEqualContents.equalDir
- tests.testers.testEqualContents.equalExe
- tests.testers.testEqualContents.fileDiff
- tests.testers.testEqualContents.fileMissing
- tests.testers.testEqualContents.nonExistentPath
- tests.testers.testEqualContents.unequalExe
- tests.testers.testEqualContents.unequalExeInDir
- tests.trivial-builders.symlinkJoin.symlinkJoin
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths-skip-missing
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths-skip-not-directories
- tests.trivial-builders.symlinkJoin.symlinkJoin-structured-attrs
- vdrPlugins.xineliboutput

---

dnf5
<pre>      |                        ^~~~~~~~~~~~~~~~
/nix/store/9v6az6ibqrvjbqpp9d4dxbz5nzzsyij1-json-c-0.19-dev/include/json-c/linkhash.h:419:25: error: &#x27;void* lh_entry_v(const lh_entry*)&#x27; defined but not used [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wno-unused-function-Werror=unused-function8;;]
  419 | static _LH_INLINE void *lh_entry_v(const struct lh_entry *e)
      |                         ^~~~~~~~~~
/nix/store/9v6az6ibqrvjbqpp9d4dxbz5nzzsyij1-json-c-0.19-dev/include/json-c/linkhash.h:408:23: error: &#x27;int lh_entry_k_is_constant(const lh_entry*)&#x27; defined but not used [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wno-unused-function-Werror=unused-function8;;]
  408 | static _LH_INLINE int lh_entry_k_is_constant(const struct lh_entry *e)
      |                       ^~~~~~~~~~~~~~~~~~~~~~
/nix/store/9v6az6ibqrvjbqpp9d4dxbz5nzzsyij1-json-c-0.19-dev/include/json-c/linkhash.h:398:25: error: &#x27;void* lh_entry_k(const lh_entry*)&#x27; defined but not used [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wno-unused-function-Werror=unused-function8;;]
  398 | static _LH_INLINE void *lh_entry_k(const struct lh_entry *e)
      |                         ^~~~~~~~~~
/nix/store/9v6az6ibqrvjbqpp9d4dxbz5nzzsyij1-json-c-0.19-dev/include/json-c/linkhash.h:376:33: error: &#x27;long unsigned int lh_get_hash(const lh_table*, const void*)&#x27; defined but not used [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wno-unused-function-Werror=unused-function8;;]
  376 | static _LH_INLINE unsigned long lh_get_hash(const struct lh_table *t, const void *k)
      |                                 ^~~~~~~~~~~
/nix/store/9v6az6ibqrvjbqpp9d4dxbz5nzzsyij1-json-c-0.19-dev/include/json-c/linkhash.h:360:36: error: &#x27;lh_entry* lh_table_head(const lh_table*)&#x27; defined but not used [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wno-unused-function-Werror=unused-function8;;]
  360 | static _LH_INLINE struct lh_entry *lh_table_head(const lh_table *t)
      |                                    ^~~~~~~~~~~~~
cc1plus: all warnings being treated as errors
make[2]: *** [libdnf5/CMakeFiles/libdnf5_obj.dir/build.make:1983: libdnf5/CMakeFiles/libdnf5_obj.dir/transaction/transaction_sr.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:1761: libdnf5/CMakeFiles/libdnf5_obj.dir/all] Error 2
make: *** [Makefile:146: all] Error 2</pre>

epson-201106w
<pre>/nix/store/xl3n26zm1kv1zhj3mma2x929f4sx3dlh-bash-5.3p20/bin/bash ../../libtool  --tag=CC   --mode=compile gcc -DHAVE_CONFIG_H -I. -I../.. -I.. -I../../include -I../memory -I../filteropt -I../raster   -fsigned-char -O2 -c -o pagemanager.lo pagemanager.c
libtool: compile:  gcc -DHAVE_CONFIG_H -I. -I../.. -I.. -I../../include -I../memory -I../filteropt -I../raster -fsigned-char -O2 -c pagemanager.c  -fPIC -DPIC -o .libs/pagemanager.o
pagemanager.c: In function &#x27;pageManagerCreate&#x27;:
pagemanager.c:155:63: error: implicit declaration of function &#x27;raster_helper_create_pipeline&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration8;;]
  155 |                 privateData-&gt;pipeline = (EpsRasterPipeline *) raster_helper_create_pipeline(&amp;page, EPS_RASTER_PROCESS_MODE_FETCHING);
      |                                                               ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~
pagemanager.c:155:41: warning: cast to pointer from integer of different size [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wint-to-pointer-cast-Wint-to-pointer-cast8;;]
  155 |                 privateData-&gt;pipeline = (EpsRasterPipeline *) raster_helper_create_pipeline(&amp;page, EPS_RASTER_PROCESS_MODE_FETCHING);
      |                                         ^
pagemanager.c: In function &#x27;pageManagerDestroy&#x27;:
pagemanager.c:188:25: error: implicit declaration of function &#x27;raster_helper_destroy_pipeline&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration8;;]
  188 |                         raster_helper_destroy_pipeline(privateData-&gt;pipeline);
      |                         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
make[3]: *** [Makefile:414: pagemanager.lo] Error 1
make[3]: Leaving directory &#x27;/build/epson-inkjet-printer-filter-1.0.0/src/pagemanager&#x27;
make[2]: *** [Makefile:511: all-recursive] Error 1
make[2]: Leaving directory &#x27;/build/epson-inkjet-printer-filter-1.0.0/src&#x27;
make[1]: *** [Makefile:476: all-recursive] Error 1
make[1]: Leaving directory &#x27;/build/epson-inkjet-printer-filter-1.0.0&#x27;
make: *** [Makefile:387: all] Error 2</pre>

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/584642
base-commit: 8d102d0206782452639df4eecb6dcbb6d0deb0f4
