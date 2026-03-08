From: "zeus-x99" <zeus-x99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] home-assistant: pin psutil to 7.1.2 for systemmonitor
Date: Sun, 08 Mar 2026 12:54:21 +0000
Message-ID: <497895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497895
X-GitHub-Login: zeus-x99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Home Assistant `2026.2.3` still ships `systemmonitor` with a hard requirement on `psutil==7.1.2`, and it imports symbols that were removed from `psutil 7.2.1`.

On nixpkgs unstable, `pkgs.home-assistant` currently ends up with `psutil 7.2.1`, which breaks `systemmonitor` at import time with:

```console
ImportError: cannot import name 'sbattery' from 'psutil._common'
```

Pin `psutil` to `7.1.2` inside the Home Assistant Python package set so `systemmonitor` matches its upstream dependency constraint again.

Resolves #496133.

## Testing

- `nix build -L .#home-assistant --no-link`
- Verified the resulting closure contains `python3.13-psutil-7.1.2`
- Verified `homeassistant.components.systemmonitor.coordinator` imports successfully from the built package

---
GitHub: https://github.com/NixOS/nixpkgs/pull/497895
base-commit: 8b125fb751ec77314834edba95eeea0bb6bc324f
