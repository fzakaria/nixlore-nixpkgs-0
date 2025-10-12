From: "vzeller" <vzeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/mautrix-whatsapp: fix config format from JSON to YAML
Date: Sun, 12 Oct 2025 18:19:04 +0000
Message-ID: <451421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451421
X-GitHub-Login: vzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

The mautrix-whatsapp bridge expects YAML configuration format, but the NixOS module was generating JSON format, causing the bridge to fail with "Legacy bridge config detected" errors.

## Changes

- Changed `settingsFormat` from `pkgs.formats.json` to `pkgs.formats.yaml` on line 13

## Testing

Tested with mautrix-whatsapp v0.12.5 on nixos-unstable. The bridge now starts successfully and generates the registration file without errors.

## Motivation

The bridge binary validates the config format on startup and rejects JSON as "legacy". The module was updated 3 months ago to support the new config structure but the format type wasn't changed from JSON to YAML.

## Checklist

- [x] Tested using sandboxing
- [x] Built on platform(s): x86_64-linux
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md )

---
GitHub: https://github.com/NixOS/nixpkgs/pull/451421
base-commit: a687349570425fd4c66de0918e21ff4c6224f2f4
