From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] nixos/xray: pick settingsFile format by extension
Date: Tue, 10 Nov 2026 16:39:09 +0000
Message-ID: <586236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586236
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261110163909.ZZ8NcYH6n5_4bQ8R799EnCSuDaHDVVF7AY2Jgc_7u08@z>

Re-opening of #581315. My previous GitHub account was banned for no reason whatsoever, so the original PR is gone. The content is unchanged.

@nix-julia @iopq tagging you again, since you already reviewed and approved the original (nixpkgs-review passed, 2 approvals). Sorry for the noise.

---

The module always mounts the config as `config.json`, so a YAML or TOML `settingsFile` is parsed as JSON and fails.

This makes the module pick the format from the file extension (`.yaml`, `.yml`, `.toml`) and fall back to JSON otherwise.

- No new options.
- Still validates with `xray -test`.
- Adds a NixOS test and `passthru.tests`.
- Supersedes #449561.

Secret-manager users need the secret's path to carry the extension, e.g. `"xray.yaml"`.

## Things done

- Built on platform: x86_64-linux
- [x] Tested, as applicable: NixOS test `nixosTests.xray`
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/586236
base-commit: b2eb39aa019cdcf9fe34945d70ec26277f42733c
