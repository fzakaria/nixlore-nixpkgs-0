From: "sagikazarmark" <sagikazarmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] restate: fix build with glibc 2.44 and on darwin
Date: Thu, 15 Oct 2026 00:31:45 +0000
Message-ID: <574205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574205
X-GitHub-Login: sagikazarmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`restate` currently fails to build on all platforms; the vendored `krb5-src` crate's build script is the first thing to break:

- **Linux** (glibc 2.44): `ccbase.c:207:8: error: assignment discards 'const' qualifier from pointer target type [-Werror=discarded-qualifiers]`, because glibc now provides C23 const-preserving `strchr`.
- **Darwin**: `/bin/sh: mig: command not found` while generating `kcmrpc.h`.

Changes:

- Add `-Wno-error=discarded-qualifiers` (GCC only).
- Add `darwin.bootstrap_cmds` (provides `mig`) on Darwin.
- Only pass `-std=gnu17` to GCC. With `mig` fixed, Darwin then fails in `rust-librocksdb-sys` / `protobuf-src` because clang rejects `-std=gnu17` for C++ sources (`invalid argument '-std=gnu17' not allowed with 'C++'`); clang already defaults to gnu17 for C.

Failing build logs: https://github.com/sagikazarmark/nix-pkg-cache/actions/runs/38402783417

Opened as a draft until full builds are confirmed. Since the package is unfree (BSL 1.1), CI won't build it.

What was verified so far:
- `nixfmt` clean; evaluates on x86_64-linux, aarch64-linux and aarch64-darwin with the expected flags/inputs.
- aarch64-darwin (via override, `doCheck = false`): `mig` fix confirmed, `krb5-src` builds; the clang `-std=gnu17` failure that followed is what the third change addresses. Full build with all three changes not yet completed.
- Linux: not yet built.

**AI disclosure:** the diagnosis and this change were produced with Claude Code (claude-opus-5-5); see the `Assisted-by:` trailer. It will be reviewed by me before being marked ready.

## Things done

- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/574205
base-commit: 1e7da2489c0ba3a06bceec1b444fbc02c5223ab1
