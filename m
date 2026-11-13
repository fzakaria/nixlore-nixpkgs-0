From: "connerohnesorge" <connerohnesorge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] [25.11] hyperscan: 5.4.2 -> 5.4.2.1
Date: Fri, 13 Nov 2026 09:40:35 +0000
Message-ID: <587580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587580
X-GitHub-Login: connerohnesorge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #587331 (CVE-2026-28730, CVE-2026-33094, CVE-2026-34017, CVE-2026-40216, CVE-2026-40424, CVE-2026-63540).

`hyperscan` was removed from master in #579636, so this targets `release-25.11` directly. Same commits as #587576 (26.05).

Upstream changes: https://github.com/intel/hyperscan/compare/v5.4.2...v5.4.2.1

5.4.2.1 adds OpenSSL (HMAC-SHA256 database integrity) and has three build issues that this works around:

- `cmake/build_wrapper.sh` locates libcrypto with `cc --print-file-name=libcrypto.so`, which fails in the sandbox. FAT_RUNTIME then prefixes the OpenSSL symbols (`avx2_HMAC`, ...) and linking fails. Point it at `${lib.getLib openssl}`.
- `unit-hyperscan` calls the internal `hs_db_free` / `hs_db_unprotect`, which are hidden by `-fvisibility=hidden` in shared builds. Export them (adds two symbols to `libhs.so`).
- `tools/hscollider/UltimateTruth.cpp` includes `util/hash_util.h`, which is not in the upstream repo (tag or master). hscollider is an uninstalled test tool built only with `withStatic`, so skip it.

`python3Packages.hyperscan` links the static `libhs.a` and now also needs `-lcrypto`, otherwise import fails with `undefined symbol: CRYPTO_memcmp`.

Note: `SomOverflow.AllocScratchAcceptsMaxNonOverflowSomCount` in `unit-hyperscan` peaks at ~7 GB RSS. It was OOM-killed locally when the shared and static variants ran their checks concurrently on a 15 GB machine, and passes when built alone.

This PR was prepared with Claude Code (claude-opus-5-5); both commits carry an `Assisted-by:` trailer. I reviewed the diff and build results.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - Built all reverse dependencies manually instead: `hyperscan` (unit-hyperscan: 4191 passed), `hyperscan.override { withStatic = true; }` (unit-hyperscan: 4191 passed, unit-chimera: 263 passed), `python3Packages.hyperscan` 0.7.28 (27 passed). `babeldoc` is not in 25.11.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/587580
base-commit: cd648d6ea62bc0ffba91e61fcfe5e33c1e2004b1
