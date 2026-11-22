From: "tjswysqh-afk" <tjswysqh-afk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] rosec: 0.0.34 -> 0.0.40 and trust packaged wasm providers
Date: Sun, 22 Nov 2026 09:08:58 +0000
Message-ID: <591653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591653
X-GitHub-Login: tjswysqh-afk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Update rosec and its three source-built WASM providers from 0.0.34 to 0.0.40.

Since 0.0.38 the host can embed `ROSEC_PACKAGED_PROVIDERS` at compile time (`rosec-wasm/build.rs`). Each entry is an absolute path plus the SHA-256 of the `.wasm` and the adjacent `.wasm.policy.toml`. Discovery scans those directories. If the path and both hashes match, the files are trusted as a package digest and no minisign is needed. A mismatch fails closed.

Each source-built provider is installed as `$out/lib/rosec/providers/<name>.wasm`, next to its policy sidecar. The installed files are hashed and passed to the host build as a JSON file via `ROSEC_PACKAGED_PROVIDERS`. The embedded path is the provider output itself; a `symlinkJoin` path would not match and would fail closed. `rosecFull` still selects the three providers; changing that set rebuilds the host, which upstream requires.

This replaces the provider half of #559492. That PR already has a working store route for 0.0.34: signed `-bin` releases, `substituteInPlace` of `SYSTEM_PLUGIN_DIR`, and `broken = true` on the source providers. It does not only mark packages broken. This bump makes that substitution and those `-bin` packages unnecessary for these three providers. It does not close #559492.

## Testing

- Built `rosec`, `rosecFull`, and `pkgsCross.wasi32.{rosec-bitwarden-pm,rosec-bitwarden-sm,rosec-gnome-keyring}` on x86_64-linux. The cargo tests passed after giving the sandbox a session bus and a writable `HOME`.
- `rosec provider kinds` on that `rosecFull` lists `bitwarden-pm`, `bitwarden-sm`, and `gnome-keyring`.
- `rosec provider validate` reports `authenticity: ✓ verified (embedded package hashes (package-manager trust))` for all three.
- `nixosTests.rosec` was not run; it needs a QEMU VM. The host commands above check that the kinds include `bitwarden-pm` and that trust comes from the package digest. The NixOS test is updated to use `rosecFull` and assert the same output.

## Disclosure

Assisted by Grok (grok-4.7). I reviewed the upstream discovery code and the resulting Nix expressions; the hashes come from the builds above.

## Things done

- Built on platform:
  - [x] x86_64-linux
- Tested, as applicable:
  - [ ] [NixOS test(s)](https://nixos.org/manual/nixos/stable/index.html#sec-nixos-tests) — not run; see above
  - [x] package build and `rosec provider validate`
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).
- [x] Follows the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy), including the `Assisted-by:` trailer.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/591653
base-commit: 478c8314389ef60a6286b825d8ab363ab62f73bd
