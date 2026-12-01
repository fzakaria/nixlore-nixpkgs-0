From: "sergioia-dev" <sergioia-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] orca-ade: init at 1.4.285
Date: Tue, 01 Dec 2026 21:41:26 +0000
Message-ID: <596292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596292
X-GitHub-Login: sergioia-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


## Things done

Upstream [Orca](https://github.com/stablyai/orca) only publishes prebuilt release assets; there is
no source build path (the repo builds an Electron app through bun, pnpm patches and
electron-builder native hooks). This package unpacks the official
`orca-ide_1.4.285_amd64.deb` with `dpkg-deb -x`, runs `autoPatchelfHook` over it and exposes the
upstream launcher as `orca-ade` (upstream renames the binary to `orca-ide` in the Debian package to
avoid clashing with the GNOME Orca screen reader).

As this is a binary repack, it probably belongs under the `orca-bin` name and the `8.has: package
(binary)` label — happy to rename if that is preferred.

- Built on platform(s)
  - [x] x86-64 Linux
  - [ ] aarch64 Linux
  - [ ] x86-64 Darwin
  - [ ] aarch64 Darwin
- [ ] Tested, as applicable:
  - [x] `nix build .#orca-ade` — built locally and `./result/bin/orca-ade --version` prints
        `1.4.285`
  - [ ] ran the test suite (no tests: binary repack of an upstream release)
  - [ ] ran `nixpkgs-review` (not run)
- [ ] Added a release note to `doc/release-notes` if applicable (not applicable)
- [ ] Ensured that relevant documentation is up to date (not applicable)
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside
      [tests](https://github.com/NixOS/nixpkgs/tree/master/nixos/tests)) (not applicable)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md)

/cc @sergioia-dev

---
GitHub: https://github.com/NixOS/nixpkgs/pull/596292
base-commit: e405272af8436079aa3ed86a4f2c7aad54ed4244
