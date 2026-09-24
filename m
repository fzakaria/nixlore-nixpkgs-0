From: "autopeasant" <autopeasant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] openlinkhub: provision writable state and add NixOS service
Date: Thu, 24 Sep 2026 14:58:28 +0000
Message-ID: <566538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566538
X-GitHub-Login: autopeasant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem

`nix run nixpkgs#openlinkhub` immediately panics in `dashboard.loadThemes()` when launched from an ordinary directory. The package installs its assets under `opt/OpenLinkHub`, while the application resolves both assets and writable state relative to its current working directory. A bare binary symlink cannot satisfy both requirements. See #566535.

## Change

- Replace the bare binary symlink with a launcher that provisions an XDG state directory, changes into it, and executes the original binary.
- Link the read-only `static` and `web` trees on every start. Copy database files only when absent, without preserving Nix store file modes. Let the application create and migrate its own JSON configuration. Record the package version in the state directory.
- Add `services.openlinkhub` with a persistent system user matching the package's udev rules, `StateDirectory=openlinkhub`, and a provisioning `ExecStartPre`.
- Add a VM test for service startup, WebUI response, writable database files, and preservation of state across a restart.

## Verification

- Before: `cd /tmp/olh-repro && nix run nixpkgs#openlinkhub` panicked at `dashboard.go:165`.
- Built the modified package and ran its launcher from `/tmp/olh-repro`; the WebUI returned HTTP 200 and copied database files had mode 644.
- Ran a NixOS VM against the modified package and module; the service became active and the WebUI answered.
- Ran `nixfmt --check` on the changed Nix files.

Existing database files are deliberately retained across upgrades. New packaged files are added; corrections to existing reference data are not overwritten.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/566538
base-commit: b2dbb5dbf7b9cd214e8d3ef4d33c791ff0de51cb
