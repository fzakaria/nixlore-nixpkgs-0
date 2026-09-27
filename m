From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/12] gettext: Split into multiple packages
Date: Sun, 27 Sep 2026 13:11:08 +0000
Message-ID: <567488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567488
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes https://github.com/NixOS/nixpkgs/issues/73288

As suggested by upstream, we should use separate packages for each component:

- `gettext-runtime`
  > Contents: Runtime libraries and programs.
  > Audience: Anyone who wants to run internationalized programs.
  - contains `libintl` (on !(glibc||musl) systems)
  - contains `bin/{envsubst,gettext,gettext.sh,ngettext,printf_gettext,printf_ngettext}`
  - contains `lib/preloadable_libintl.so` (not on Musl for some reason)

- `gettext-tools`
  > Contents: Tools and documentation for developers and translators.
  > Audience: Anyone who wants to develop or localize internationalized programs, i.e. developers and translators.

  - depends on `libtextstyle`
  - ⚠️ supposedly should depend on `gettext-runtime` but we cannot remove that from the tarball to ensure it since tools also pull in m4 files from the runtime source directory
  - should contain devtools
  - ❌ does not build
    ```
    gcc -DLOCALEDIR=\"/nix/store/2r3i7whvkfwm3qzv0s3i4f8r3jcvllcp-gettext-tools-1.0/share/locale\" -DUSEJAVA=0 -DGETTEXTJAR=\"/nix/store/2r3i7whvkfwm3qzv0s3i4f8r3jcvllcp-gettext-tools-1.0/share/gettext\"\"/gettext.jar\" -DBINDIR=\"/nix/store/2r3i7whvkfwm3qzv0s3i4f8r3jcvllcp-gettext-tools-1.0/bin\" -DLIBDIR=\"/nix/store/2r3i7whvkfwm3qzv0s3i4f8r3jcvllcp-gettext-tools-1.0/lib\" -DLIBEXECDIR=\"/nix/store/2r3i7whvkfwm3qzv0s3i4f8r3jcvllcp-gettext-tools-1.0/libexec\" -DGETTEXTDATADIR=\"/nix/store/2r3i7whvkfwm3qzv0s3i4f8r3jcvllcp-gettext-tools-1.0/share/gettext\" -DPROJECTSDIR=\"/nix/store/2r3i7whvkfwm3qzv0s3i4f8r3jcvllcp-gettext-tools-1.0/share/gettext\"\"/projects\" -DEXEEXT=\"\" -DHAVE_CONFIG_H -I. -I..  -I.. -I../tree-sitter-0.23.2/lib/include -I../libgrep -I../libgrep -I../gnulib-lib -I../gnulib-lib -I../../gettext-runtime/intl -I../../gettext-runtime/intl -DINSTALLDIR=\"/nix/store/2r3i7whvkfwm3qzv0s3i4f8r3jcvllcp-gettext-tools-1.0/bin\"   -fopenmp -g -O2 -c -o ../../gettext-runtime/intl/msginit-localealias.o `test -f '../../gettext-runtime/intl/localealias.c' || echo './'`../../gettext-runtime/intl/localealias.c
    In file included from ../../gettext-runtime/intl/localealias.c:88:
    ../../gettext-runtime/intl/gettextP.h:73:11: fatal error: libgnuintl.h: No such file or directory
       73 | # include "libgnuintl.h"
          |           ^~~~~~~~~~~~~~
    compilation terminated.
    make[3]: *** [Makefile:6979: ../../gettext-runtime/intl/msginit-localealias.o] Error 1
    make[3]: Leaving directory '/build/gettext-1.0/gettext-tools/src'
    make[2]: *** [Makefile:5213: all] Error 2
    make[2]: Leaving directory '/build/gettext-1.0/gettext-tools/src'
    make[1]: *** [Makefile:4269: all-recursive] Error 1
    make[1]: Leaving directory '/build/gettext-1.0/gettext-tools'
    make: *** [Makefile:4129: all] Error 2
    ```
- `libtextstyle`
  > Contents: Text styling library.
  > Audience: Anyone who wants to run or develop programs that produce styled text, to be displayed in a terminal emulator.

  - 🙀 depends on vendored libcroco, which depends on vendored libxml2 (https://github.com/NixOS/nixpkgs/pull/475301)

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
Allow using the hook in by-name packages

---
GitHub: https://github.com/NixOS/nixpkgs/pull/567488
base-commit: 62133d5cc10c8a942c08911da1c2baed665c9d8f
