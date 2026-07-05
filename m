From: "benjajaja" <benjajaja@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mdfried: add pdf support, 0.22.2 -> 0.22.4
Date: Sun, 05 Jul 2026 09:46:48 +0000
Message-ID: <538631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538631
X-GitHub-Login: benjajaja
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

- Adds PDF rendering support via `mupdf-sys` (feature flag `pdf`)
- Bumps from 0.22.2 → 0.22.4 (latest upstream release)
- Includes necessary build infrastructure for mupdf: `bindgenHook`, `gperf`, `python3`, `unzip`, a `make` wrapper to handle read-only store paths, and `fontconfig.dev`/`glib.dev` for mupdf's runtime deps

The `backport release-26.05` label is requested to also land this in stable, where `mdfried` is currently at 0.15.0. See #538621.

## Test plan

- [ ] `nix build .#mdfried` succeeds on Linux x86_64
- [ ] `nix build .#mdfried` succeeds on Darwin aarch64
- [ ] PDF files render correctly at runtime (`mdfried some.pdf`)
- [ ] Existing markdown rendering is unaffected

Resolves #538621

---
GitHub: https://github.com/NixOS/nixpkgs/pull/538631
base-commit: 2b0ed548b15abb5d22369de8ac65244002dc9f76
