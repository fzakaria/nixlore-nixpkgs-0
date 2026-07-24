From: "dschrempf" <dschrempf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/systemd-boot: specialisation entries sort non-deterministically under their parent generation
Date: Fri, 24 Jul 2026 05:55:42 +0000
Message-ID: <545138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/545138
X-GitHub-Login: dschrempf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Bug

With `boot.loader.systemd-boot`, the menu order of a generation and its specialisation re-rolls on every rebuild: the specialisation appears sometimes above, sometimes below its base entry, with no stable rule.

This contradicts the documented `boot.loader.systemd-boot.sortKey` behaviour:

> By default, specialisations inherit the sort key of their parent generation and will have the same value for both the sort-key and the version [...], systemd-boot will therefore sort them based on their file name, meaning that in your boot menu you will have each main generation directly followed by its specialisations sorted alphabetically by their names.

The premise (identical sort-key and version) is correct, but the conclusion no longer follows: the filenames it relies on contain no name to sort by.

## Cause

`systemd-boot-builder.py` writes base and specialisation entries with an **identical `sort-key` and `version`** (the specialisation name is only in the `title`). systemd-boot's tiebreak is then the filename — but filenames are now content hashes (`nixos-<sha256>.conf`) containing neither the generation number nor the specialisation name, so the pair's order is effectively random. The old `nixos-generation-<N>[-specialisation-<name>].conf` naming made this deterministic; content-addressed filenames removed the only field the docs rely on.

## Reproduce

1. A `boot.loader.systemd-boot` config with a `specialisation`.
2. `nixos-rebuild boot` a few times.
3. `bootctl list` — the base/specialisation order flips arbitrarily between generations (all pairs share `sort-key: nixos` and an identical `version`).

## Possible fixes

- Give specialisation entries a stable, name-derived suffix in `version` (or `sort-key`) so the tiebreak resolves before the hashed filename, keeping pairs grouped and newest-first.
- Or, at minimum, fix the `sortKey` docs to stop promising name-based ordering that content-hash filenames cannot deliver.

A distinct per-specialisation `sortKey` only makes order deterministic by *decoupling* the specialisation from its generation, so it is not a substitute for the documented default.

## Related

- NixOS/nixpkgs#337089 — metadata encoded in filenames / new `/boot` format
- systemd/systemd#24807 — boot-menu version ordering / sort-key discussion

## Metadata

- `nixos-version`: 26.11.20260723.e2587ca (Zokor)
- systemd-boot: systemd 261, stock `boot.loader.systemd-boot`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/545138
