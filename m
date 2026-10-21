From: "GrahamDennis" <GrahamDennis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] s2geometry: 0.12.0 -> 0.14.0
Date: Wed, 21 Oct 2026 02:10:27 +0000
Message-ID: <576645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576645
X-GitHub-Login: GrahamDennis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update s2geometry from 0.12.0 to 0.14.0, the latest upstream release.

Changelogs: [v0.13.0](https://github.com/google/s2geometry/releases/tag/v0.13.0), [v0.13.1](https://github.com/google/s2geometry/releases/tag/v0.13.1), [v0.14.0](https://github.com/google/s2geometry/releases/tag/v0.14.0)

r-ryantm has tried this update since January 2026 (first 0.13.1, then 0.14.0), and every attempt fails ([logs](https://nixpkgs-update-logs.nix-community.org/s2geometry/)). The bot keeps the `abseil-cpp_202407` pin from #463818, but 0.13.0 and later need abseil-cpp LTS 20250814. The build then stops with `cannot convert 'absl::lts_20240722::uint128' to 'unsigned int'` in `util/endian/endian.h`.

Changes:
- **abseil pin:** moved from `abseil-cpp_202407` to `abseil-cpp_202508` (20250814.2), the LTS that upstream requires and pins in its `FETCH_ABSEIL` path. The default `abseil-cpp` (20260817.0) does not work: it removed `absl/base/internal/throw_delegate.h`, which `util/gtl/compact_array.h` includes.
- **OpenSSL:** 0.14.0 removed the OpenSSL dependency from the library ([google/s2geometry#453](https://github.com/google/s2geometry/pull/453)). It is now only needed by `bignum_test`, so it is a build input only when `doCheck` is set.
- **Tests enabled:** they were disabled before as "incompatible with our version of gtest". In 0.14.0, CMake downloads googletest and benchmark with FetchContent and no longer uses `GOOGLETEST_ROOT`. The package points `FETCHCONTENT_SOURCE_DIR_{GOOGLETEST,BENCHMARK}` at `gtest.src` and `gbenchmark.src`. It sets `INSTALL_GTEST=OFF` and removes the test-only `libs2testing.a`, so the installed output is the same with or without `doCheck`. I checked this by also building with `doCheck = false`: the file list was identical.
- **Missing header:** 0.13.1 fixed the missing install of `s2/util/gtl/unaligned.h` (google/s2geometry#482), which 0.13.0 needed. 0.14.0 installs it as well.

Rebuild impact: s2geometry itself, plus `pure-maps`, its only in-tree reverse dependency. `qlever` vendors its own s2geometry source and is unaffected.

Note: upstream's CMake `project(VERSION)` is still 0.12.0, so the library is installed as `libs2.so.0.12.0`. The SONAME is still `libs2.so.0`. This is an upstream issue and does not affect consumers.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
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

Testing details (x86_64-linux):
- `s2geometry`: builds, and the upstream test suite now runs in `checkPhase`: 100% of 1896 tests passed.
- A small CMake consumer (`find_package(s2)`, links `s2::s2`, includes `s2/util/gtl/unaligned.h`) configures, builds and runs.
- `pure-maps`: the `nixpkgs-review rev HEAD` result is below. It fails, but for a reason unrelated to this PR: `libsForQt5.maplibre-native-qt` does not build on current master with GCC 16 (`-Werror=sfinae-incomplete`). That dependency does not use s2geometry, so its derivation is the same with and without this change. I added `-Wno-error=sfinae-incomplete` to maplibre-native-qt in a local overlay, used only for this test. With that, `pure-maps` builds, links against `libs2.so.0` from s2geometry-0.14.0 and abseil 20250814.2, and starts with `QT_QPA_PLATFORM=offscreen` without loader or symbol errors.

```
### `x86_64-linux`
❌ 1 package failed to build: pure-maps   (maplibre-native-qt / GCC 16, pre-existing)
✅ 1 package built: s2geometry
```

AI disclosure: this change was prepared with Claude Code (Claude Opus 5.5). This included researching the failing r-ryantm runs, drafting the package change, running the builds above and drafting this description.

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

🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/576645
base-commit: f43c96785dd2f042420b6da78c69c4c23357665c
