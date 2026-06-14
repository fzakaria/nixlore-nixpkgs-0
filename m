From: "DiogoAlbq" <DiogoAlbq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] services/parsec-host: add remote control compatibility via Sunshine backend
Date: Sun, 14 Jun 2026 17:48:13 +0000
Message-ID: <531732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531732
X-GitHub-Login: DiogoAlbq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Add `services.parsec-host` module to enable Parsec-like remote control functionality on NixOS.

Since Parsec does not officially support hosting on Linux, this module integrates **Sunshine** as the hosting backend, providing:

- High-performance remote desktop streaming (low latency)
- Input injection (keyboard/mouse control) via `uinput`
- Firewall configuration for required ports
- Dedicated service user for isolation

## Motivation

Users running NixOS who want to control their machine remotely (as a host) cannot do so with the official Parsec client, as hosting is Windows/macOS only.

## Changes

- Added `nixos/modules/services/parsec-host.nix`
- Module provides `services.parsec-host` option with `enable` and `backend` settings
- Installs `parsec` (client) and `sunshine` (hosting backend)
- Configures `uinput` udev rules for input control
- Opens firewall ports (TCP 47984, 47989; UDP 47998-48000)
- Sets up systemd service for Sunshine

## Testing

Users can enable with:

```nix
services.parsec-host = {
  enable = true;
  backend = "sunshine";
};
```

Then connect from any Parsec/Moonlight client.

## Checklist

- [ ] Tests added/updated
- [ ] Module follows NixOS conventions
- [ ] Documentation updated (if applicable)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/531732
base-commit: 109937ebafa7ee48bc6b95b74288634f8579988b
