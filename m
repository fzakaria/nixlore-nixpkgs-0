From: "vindeckyy" <vindeckyy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] presswork: init at 0.1.0
Date: Fri, 13 Nov 2026 04:17:30 +0000
Message-ID: <587503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587503
X-GitHub-Login: vindeckyy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

Add [presswork](https://github.com/vindeckyy/presswork) 0.1.0 - a memory-safe, CUPS 2.x-compatible print spooler and IPP scheduler written in Rust. It is a drop-in `cupsd` replacement: same IPP wire protocol, `cupsd.conf`/`cups-files.conf`/`printers.conf` parsing, `/var/spool/cups` layout, and filter/backend contract. Upstream `ipptool` conformance matrix passes 34/0/1 and the upstream `test/5.x` client suite passes 34/34.

Package notes:
- `fetchurl` on the release source archive (hash covers the tarball directly; happy to switch to `fetchFromGitHub` if preferred).
- `cargoLock.lockFile` vendored next to `package.nix`.
- `postInstall` uses the upstream `make install DESTDIR` FHS layout; runtime dirs (`/run/cups`, spool/log/cache) are left to the NixOS module / systemd tmpfiles rather than the package output.

## Checklist

- [ ] Built and tested on NixOS (`nixpkgs-review`) - **not run; no local nix install in the authoring environment. Marked draft until a builder can confirm.**
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md) conventions (`pkgs/by-name`, separate `maintainers:` commit)
- [x] Release notes/changelog reviewed - v0.1.0 first public release

## Maintainer entry

Adds `vindeckyy` to `maintainer-list.nix` (GitHub ID 35399491).

## Disclosure

This package recipe was prepared with LLM assistance (per nixpkgs'
LLM contribution policy). The upstream project itself is verified by
its CI conformance suite; see docs/conformance.md for methodology.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/587503
base-commit: 778d4740d8bba6c91341caea893e3a81dc7d8e6d
