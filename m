From: "fliiiix" <fliiiix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/17] treewide: Update upgrade scripts to use pcre2grep instead of pcregrep
Date: Mon, 27 Jul 2026 15:01:54 +0000
Message-ID: <546333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546333
X-GitHub-Login: fliiiix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

For #356387 use pcre2grep instead of the old pcregrep.
I tested all greps with the following shity script to ensure that it still does the same thing.
If prefered i can also just create a single commit instead of a commit per package.

Script to test
```
#!/bin/bash

# argyllcms
echo "argyllcms"
new_version="$(curl -s https://www.argyllcms.com/ |
          pcregrep -o1 '>Current Version ([0-9.]+) ')"

new_version2="$(curl -s https://www.argyllcms.com/ |
          pcre2grep -o1 '>Current Version ([0-9.]+) ')"

echo "old: $new_version new: $new_version2"

# diffoscope
echo "diffoscope"
newVersion="$(curl -s https://diffoscope.org/ | pcregrep -o1 'Latest release: ([0-9]+)')"
newVersion2="$(curl -s https://diffoscope.org/ | pcre2grep -o1 'Latest release: ([0-9]+)')"
echo "old ${newVersion} new: ${newVersion2}"

#GDB
echo "gdb"
new_version="$(curl -s https://www.sourceware.org/gdb/ |
          pcregrep -o1 '<h3>GDB version ([0-9.]+)</h3>')"
new_version2="$(curl -s https://www.sourceware.org/gdb/ |
          pcre2grep -o1 '<h3>GDB version ([0-9.]+)</h3>')"
echo "old: $new_version new: $new_version2"

# mc
echo "mc"
new_version="$(curl -s https://midnight-commander.org/ | pcregrep -o1 'Current version is: (([0-9]+\.?)+);')"
new_version2="$(curl -s https://midnight-commander.org/ | pcre2grep -o1 'Current version is: (([0-9]+\.?)+);')"
echo "old: $new_version new: $new_version2"

# mpfr
echo "mpfr"
new_version="$(curl -s https://www.mpfr.org/mpfr-current/ |
          pcregrep -o1 '<title>GNU MPFR version ([0-9.]+)</title>')"
new_version2="$(curl -s https://www.mpfr.org/mpfr-current/ |
          pcre2grep -o1 '<title>GNU MPFR version ([0-9.]+)</title>')"
echo "old: $new_version new: $new_version2"

# mpg123
echo "mpg123"
new_version="$(curl -s https://mpg123.org/download.shtml |
          pcregrep -o1 '<a href="download/mpg123-([0-9.]+).tar.bz2">')"
new_version2="$(curl -s https://mpg123.org/download.shtml |
          pcre2grep -o1 '<a href="download/mpg123-([0-9.]+).tar.bz2">')"
echo "old: $new_version new: $new_version2"

# mutt
echo "mutt"
new_version="$(curl -s http://www.mutt.org/download.html |
          pcregrep -o1 'The current stable public release version is ([0-9.]+).')"
new_version2="$(curl -s http://www.mutt.org/download.html |
          pcre2grep -o1 'The current stable public release version is ([0-9.]+).')"
echo "old: $new_version new: $new_version2"

# poke
echo "poke"
new_version="$(curl -s https://www.jemarch.net/poke |
          pcregrep -o1 '>poke ([0-9.]+)</a>')"
new_version2="$(curl -s https://www.jemarch.net/poke |
          pcre2grep -o1 '>poke ([0-9.]+)</a>')"
echo "old: $new_version new: $new_version2"

# postfix
echo "postfix"
new_version="$(curl -s https://postfix-mirror.horus-it.com/postfix-release/index.html |
    pcregrep -o1 '"official/postfix-([0-9.]+)[.]tar[.]gz">' | head -n1)"
new_version2="$(curl -s https://postfix-mirror.horus-it.com/postfix-release/index.html |
    pcre2grep -o1 '"official/postfix-([0-9.]+)[.]tar[.]gz">' | head -n1)"
echo "old: $new_version new: $new_version2"

# serd
echo "serd"
new_version="$(curl -s https://drobilla.net/category/serd/ |
          pcregrep -o1 'download.drobilla.net/serd-([0-9.]+).tar.xz' |
          head -n1)"
new_version2="$(curl -s https://drobilla.net/category/serd/ |
          pcre2grep -o1 'download.drobilla.net/serd-([0-9.]+).tar.xz' |
          head -n1)"
echo "old: $new_version new: $new_version2"

# sgt-puzzles
echo "sgt-puzzles"
version="$(curl -sI 'https://www.chiark.greenend.org.uk/~sgtatham/puzzles/puzzles.tar.gz' | grep -Fi Location: | pcregrep -o1 'puzzles-([0-9a-f.]*).tar.gz')"
version2="$(curl -sI 'https://www.chiark.greenend.org.uk/~sgtatham/puzzles/puzzles.tar.gz' | grep -Fi Location: | pcre2grep -o1 'puzzles-([0-9a-f.]*).tar.gz')"
echo "old: $version new: $version2"

# slang
echo "slang"
new_version="$(curl -s https://www.jedsoft.org/slang/ |
          pcregrep -o1 'Version ([0-9.]+)</td>')"
new_version2="$(curl -s https://www.jedsoft.org/slang/ |
          pcre2grep -o1 'Version ([0-9.]+)</td>')"
echo "old: $new_version new: $new_version2"

# sratom
echo "sratom"
new_version="$(curl -s https://drobilla.net/category/sratom/ |
          pcregrep -o1 'download.drobilla.net/sratom-([0-9.]+).tar.xz' |
          head -n1)"
new_version2="$(curl -s https://drobilla.net/category/sratom/ |
          pcre2grep -o1 'download.drobilla.net/sratom-([0-9.]+).tar.xz' |
          head -n1)"
echo "old: $new_version new: $new_version2"

# trunk-io
echo "trunk-io"
version="$(curl -fsSL https://trunk.io/releases/trunk | grep -Fi 'readonly TRUNK_LAUNCHER_VERSION=' | pcregrep -o1 '"(\d+(?:\.\d+)+)"')"
version2="$(curl -fsSL https://trunk.io/releases/trunk | grep -Fi 'readonly TRUNK_LAUNCHER_VERSION=' | pcre2grep -o1 '"(\d+(?:\.\d+)+)"')"
echo "old: $version new: $version2"

# valgrind
echo "valgrind"
new_version="$(curl -s https://valgrind.org/ |
          pcregrep -o1 'Current release: .*>valgrind-([0-9.]+)</a>')"
new_version2="$(curl -s https://valgrind.org/ |
          pcre2grep -o1 'Current release: .*>valgrind-([0-9.]+)</a>')"
echo "old: $new_version new: $new_version2"

#xz
echo "xz"
new_version="$(curl -s https://tukaani.org/xz/ |
          pcregrep -o1 '>xz-([0-9.]+)[.]tar[.]xz</a>' |
          head -n1)"
new_version2="$(curl -s https://tukaani.org/xz/ |
          pcre2grep -o1 '>xz-([0-9.]+)[.]tar[.]xz</a>' |
          head -n1)"
echo "old: $new_version new: $new_version2"

#guile
echo "guile"
new_version="$(curl -s https://www.gnu.org/software/guile/download/ |
          pcregrep -o1 '"https://ftp.gnu.org/gnu/guile/guile-(3[.0-9]+).tar.gz"')"
new_version2="$(curl -s https://www.gnu.org/software/guile/download/ |
          pcre2grep -o1 '"https://ftp.gnu.org/gnu/guile/guile-(3[.0-9]+).tar.gz"')"
echo "old: $new_version new: $new_version2"
```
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/546333
base-commit: c5429682e09b8b9e7d8819c23035618ceffee474
