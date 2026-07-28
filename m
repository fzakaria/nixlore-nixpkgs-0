From: "brianmcgillion" <brianmcgillion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] swtpm: fix cross-compilation
Date: Tue, 28 Jul 2026 05:43:54 +0000
Message-ID: <546557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546557
X-GitHub-Login: brianmcgillion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

configure.ac probes for the openssl CLI:

    AC_CHECK_PROG([OPENSSL_CLITOOL], [openssl], [yes], [no])
    AS_IF([test "$OPENSSL_CLITOOL" != "yes"],
        [AC_MSG_ERROR("Could not find openssl tool. Is openssl installed?")])

swtpm gained this check when it switched its local CA from the gnutls certtool to the openssl CLI in 0.10.1-unstable-2026-05-21.

openssl is currently only in buildInputs, for the library. Natively that happens to satisfy the probe as well, since build == host means the buildInputs bin dirs land on PATH anyway, but when cross-compiling they go to HOST_PATH instead and configure aborts:

    configure: error: "Could not find openssl tool. Is openssl installed?"

Add openssl to nativeBuildInputs so the build-platform CLI is on PATH. The probe is only a presence test -- the path baked into swtpm_localca is already substituted to the host openssl via lib.getExe -- so this does not change what the built package runs.

Tested with `nix build -f . pkgsCross.aarch64-multiplatform.swtpm`, which fails on master and succeeds with this change.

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
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].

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
GitHub: https://github.com/NixOS/nixpkgs/pull/546557
base-commit: 0d520c8698df0dbbc1951b1066b7e26e3b606249
