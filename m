From: "timoteuszelle" <timoteuszelle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] framework-led-matrix-monitor: init at 2.1.3
Date: Sun, 23 Nov 2025 13:30:43 +0000
Message-ID: <464268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464268
X-GitHub-Login: timoteuszelle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add `framework-led-matrix-monitor` at 2.1.3, a system monitor for Framework Laptop 16 LED matrix modules.

An earlier revision of this PR targeted 1.1.1. Upstream has since moved to the `led_mon` layout, so this update packages the current release instead of that snapshot. The branch is rebased onto current master.

## Package

- `pkgs.framework-led-matrix-monitor`
- Source: https://github.com/timoteuszelle/led-matrix/releases/tag/v2.1.3
- Executable: `led-matrix-monitor`
- Runtime dependencies include the equalizer stack (`scipy`, `sounddevice`, `pulsectl`), with `inputmodule-control` and `pactl` on `PATH`
- `iplocate` is not in nixpkgs. IP-based weather lookup is unavailable. Zip code and latitude/longitude lookups still work.
- Upstream `pyproject.toml` still describes the pre-2.0 modules, so the expression installs `led_mon` directly.

## NixOS

`services.led-matrix-monitoring` is defined in `nixos/modules/hardware/led-matrix-monitoring.nix`.

```nix
services.led-matrix-monitoring = {
  enable = true;
  layout = {
    duration = 10;
    quadrants = {
      topLeft = [{ name = "cpu"; }];
      bottomLeft = [{ name = "mem-bat"; }];
      topRight = [{ name = "disk"; }];
      bottomRight = [{ name = "net"; }];
    };
  };
};
```

## Maintainer

Adds `timoteuszelle` to `maintainers/maintainer-list.nix`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/464268
base-commit: 78c766b3ba11d557bd2748b41bae0a8c9fafff0f
