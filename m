From: "janb84" <janb84@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ld64: static initializers run out of order in binaries with more than 128 initializers
Date: Mon, 28 Sep 2026 11:44:21 +0000
Message-ID: <567844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/567844
X-GitHub-Login: janb84
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

`ld64` writes the static initializer table out of order once it holds more than 128 entries. In a Mach-O binary with n > 128 entries in `__TEXT,__init_offsets`, the first initializer and the one at index n/2 trade places. Every other entry stays where it was.

This breaks C++ code that relies on the order of dynamic initialization within a translation unit, which the standard guarantees. Bitcoin Core ran into this bug with the Bitcoin Core v32.0rc1 [PR 36246](https://github.com/bitcoin/bitcoin/pull/36246). A simple `bitcoind --version` aborted before reaching `main()` because an `inline const std::map` was initialized before the map its initializer reads, see [bitcoin/bitcoin#36281](https://github.com/bitcoin/bitcoin/issues/36281). We worked around it (for now) by reverting the affected variables to internal linkage, also mentioned in the issue.

The bug is in Apple's source, not in the nixpkgs patches. I'm reporting it here because nixpkgs ships the affected linker and already has patches in place. Three things combine to cause the swap:

1. `passes/inits.cpp` turns `__mod_init_func` into `__TEXT,__init_offsets` and creates one `InitOffsetAtom` per initializer, in the right order. Every one of these atoms returns [`file() == NULL`](https://github.com/apple-oss-distributions/ld64/blob/ld64-957.1/src/ld/passes/inits.cpp#L55), [`name() == "init-offset"`](https://github.com/apple-oss-distributions/ld64/blob/ld64-957.1/src/ld/passes/inits.cpp#L56) and [`objectAddress() == 0`](https://github.com/apple-oss-distributions/ld64/blob/ld64-957.1/src/ld/passes/inits.cpp#L58).
2. The [order pass runs after the inits pass](https://github.com/apple-oss-distributions/ld64/blob/ld64-957.1/src/ld/ld.cpp#L1537-L1544). `typeInitOffsets` is missing from the [switch of section types that skip sorting](https://github.com/apple-oss-distributions/ld64/blob/ld64-957.1/src/ld/passes/order.cpp#L661), which covers stubs, lazy and non-lazy pointers and two ObjC sections. So the whole section goes through [`std::sort`](https://github.com/apple-oss-distributions/ld64/blob/ld64-957.1/src/ld/passes/order.cpp#L694). The [comparator](https://github.com/apple-oss-distributions/ld64/blob/ld64-957.1/src/ld/passes/order.cpp#L177) ends with [file ordinal, `objectAddress()` and `getUserVisibleName()`](https://github.com/apple-oss-distributions/ld64/blob/ld64-957.1/src/ld/passes/order.cpp#L252-L271) as tie-breakers. [`getUserVisibleName()`](https://github.com/apple-oss-distributions/ld64/blob/ld64-957.1/src/ld/ld.hpp#L1299) is derived from `name()`, so it is `"init-offset"` for all of them. Every key is the same for every init-offset atom, so the comparator never reports one as less than another. They are all equivalent.
3. `std::sort` is not stable. Above libc++'s `__ninther_threshold` of 128, introsort picks its pivot with Tukey's ninther. It runs four `__sort3` calls on sample points and then does `iter_swap(first, first + len / 2)`. With all atoms equivalent, the `__sort3` calls change nothing, so that swap is the only change. The partition and insertion-sort steps that follow move nothing either, and the swap survives. At 128 entries or fewer, libc++ picks a median of three with `__sort3(mid, first, last - 1)`, which is also a no-op on equivalent keys, so the table stays as it was.

### Steps to reproduce

On an aarch64-darwin machine with the nixpkgs clang wrapper. The script builds a program with 200 static initializers where the initializer at position 100 reads a map initialized at position 99.

repro.sh
(reproducer made with help from CLaude opus 5.5 )
```bash
#!/usr/bin/env bash
# usage: [CXX=clang++] [CXXFLAGS=...] ./repro.sh [extra link flags, e.g. --ld-path=/path/to/ld64.lld]
set -euo pipefail

CXX=${CXX:-clang++}
read -r -a cxxflags <<< "${CXXFLAGS:-}"
dir=$(mktemp -d)
cd "$dir"

cat > maps.h <<'EOF'
#pragma once
#include <map>
#include <string>
enum Flag : unsigned { F_A = 1, F_B = 2 };
inline const std::map<Flag, std::string> TO_STRING{{F_A, "a"}, {F_B, "b"}};
inline const std::map<std::string, Flag> FROM_STRING{{TO_STRING.at(F_A), F_A}, {TO_STRING.at(F_B), F_B}};
EOF

cat > main.cpp <<'EOF'
#include <cstdio>
#include <vector>
static const std::vector<int> g_main{1, 2, 3}; // position 0
size_t Count();
int main() { std::printf("ok, %zu entries\n", Count()); }
EOF

cat > user.cpp <<'EOF'
#include "maps.h"
size_t Count() { return FROM_STRING.size(); } // TO_STRING at 99, FROM_STRING at 100
EOF

filler() { # one translation unit with <count> inline variables, each with its own initializer
    local name=$1 count=$2
    {
        echo '#include <vector>'
        for ((i = 0; i < count; i++)); do
            echo "inline const std::vector<unsigned char> ${name}_${i}{$((i % 256)), 0x73};"
        done
        echo "int Use_${name}() { return ${name}_0.size(); }"
    } > "${name}.cpp"
}
filler fill_a 98 # positions 1..98
filler fill_b 99 # positions 101..199

for f in main fill_a user fill_b; do
    "$CXX" "${cxxflags[@]}" -std=c++20 -O2 -c "$f.cpp" -o "$f.o"
done
"$CXX" "${cxxflags[@]}" "$@" main.o fill_a.o user.o fill_b.o -o repro

echo "init entries: $(otool -X -s __TEXT __init_offsets repro | awk '{n += NF - 1} END {print n}')"
./repro
```
```
# Default link through the clang wrapper (which uses nixpkgs ld64)
$ ./repro.sh
init entries: 200
Abort trap: 6

# Same program, linked with lld instead
$ ./repro.sh --ld-path=$(command -v ld64.lld)
init entries: 200
ok, 2 entries
```
The abort comes from dyld, which reports "c++ exception thrown in static initializer". FROM_STRING's initializer ran first and called .at() on TO_STRING, which was still empty. The swap only happens above 128 initializers. A binary with 128 runs fine, and one with 129 is already affected.

### Expected behaviour

The linker keeps the initializers in the order the object files emit them. The C++ standard requires this order for dynamic initialization of variables within a translation unit. lld and Apple's current (newer) linker both keep the sorting.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

I relinked identical object files with each linker below and checked `LC_BUILD_VERSION` to confirm which linker actually ran.

| Linker | `__init_offsets` order |
|---|---|
| nixpkgs `ld64-957.1`, three different store paths, all reporting `ld64-956.6` for `-v` | entry 0 and entry n/2 swapped |
| cctools-port ld64 956.6, unpatched Apple source, built on Debian against libc++ | same swap |
| cctools-port ld64 956.6, built on Debian against libstdc++ | nearly every entry moves |
| lld 19.1.7 and 21.1.8 | keeps order |
| Apple ld-27037.1 from the Command Line Tools | keeps order |

The unpatched cctools-port build shows the same swap, and none of the nixpkgs patches touch `order.cpp`, `inits.cpp` or the comparator. The bug is in Apple's code.

I built and tested two candidate fixes against cctools-port 956.6, the same source nixpkgs uses. The patch adds `typeInitOffsets` to the section types that skip sorting, next to the stub and pointer sections that are already exempt. Like those, `passes/inits.cpp` already creates these atoms in the right order, so sorting them only risks breaking it.
```diff
--- a/src/ld/passes/order.cpp
+++ b/src/ld/passes/order.cpp
@@ -660,6 +660,7 @@
 
 		bool needsSort = true;
 		switch ( sect->type() ) {
+			case ld::Section::typeInitOffsets:
 			case ld::Section::typeTempAlias:
 			case ld::Section::typeStub:
 			case ld::Section::typeLazyPointer:
```
I linked the same object files with the unpatched ld64 and with each patched build, then ran the results on macOS. Two programs were tested. One is the reproducer above. The other is a macOS cross build of Bitcoin Core v32.0rc1 [PR 36246](https://github.com/bitcoin/bitcoin/pull/36246),  `bitcoind` has 188 initializers if build with `ZMQ` support.

| ld64 build | Reproducer | bitcoind, 188 entries |
|---|---|---|
| unpatched | 1 object misordered, entry 0 is `FROM_STRING` from `user.o`, aborts with exit code 134 | 2 objects misordered, entry 0 is `STRING_TO_WALLET_FLAG` from `libbitcoin_wallet.a(export.cpp.o)`, aborts with exit code 134 |
| `typeInitOffsets` exempt | 0 misordered, entry 0 is from `main.o`, runs | 0 misordered, entry 0 is from `bitcoind.cpp.o`, prints its version |

Using an other linker works, for example with `-fuse-ld=lld` or `--ld-path=$(command -v ld64.lld)`.

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 27.0.0, macOS 27.0`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.35.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/wq13ddg1wii8p8nraa31rqq1zq070cvs-nixpkgs/nixpkgs`

### Are you using nix-darwin?

No, I am not using nix-darwin.

### Notify maintainers

@emilazy
@Samasaur1
@reckenrode
@toonn

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/567844
