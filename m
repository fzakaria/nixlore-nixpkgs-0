From: "AndyCappDev" <AndyCappDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tuxbox: 3.1.6 -> 3.1.7
Date: Wed, 29 Jul 2026 03:27:46 +0000
Message-ID: <546943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/546943
X-GitHub-Login: AndyCappDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream author here. [v3.1.7](https://github.com/AndyCappDev/tuxbox/releases/tag/v3.1.7) is out — mostly bug fixes, but one of them needs a packaging change rather than just a version bump.

### The main fix won't reach Nix users via a bump alone

3.1.7 adds a udev rule that stops ModemManager probing the TourBox's CDC-ACM serial port. Without it ModemManager fights the driver for `/dev/ttyACM*`, and the device disconnects and reconnects in a loop:
```
Serial read error: device reports readiness to read but returned no data
(device disconnected or multiple access on port?)
```
Upstream ships that rule from `install.sh`, which NixOS doesn't run. The package's `postInstall` currently writes only `99-tuxbox-uinput.rules`, so the fix would need adding alongside it — something like:
```nix
# Keep ModemManager off the TourBox serial port
mkdir -p $out/lib/udev/rules.d/
cat > $out/lib/udev/rules.d/99-tuxbox-modemmanager.rules <<'EOF'
SUBSYSTEM=="tty", ATTRS{idVendor}=="c251", ATTRS{idProduct}=="2005", ENV{ID_MM_DEVICE_IGNORE}="1"
SUBSYSTEM=="tty", ATTRS{idVendor}=="2e3c", ATTRS{idProduct}=="5740", ENV{ID_MM_DEVICE_IGNORE}="1"
EOF
```
`c251:2005` is the Elite/Elite Plus; `2e3c:5740` is the Neo, which uses ArteryTek's generic CDC ID and is the one ModemManager tends to probe hardest.

This isn't hypothetical — a NixOS user hit it with a Neo and reported it as AndyCappDev/tuxbox#53. Adding the equivalent rule to their `configuration.nix` resolved the disconnect loop.

### Other fixes in 3.1.7

- USB read loop no longer decodes device response frames as button presses — it was injecting phantom keystrokes and leaving modifier keys stuck down
- BLE driver no longer crashes into an infinite reconnect loop when BlueZ returns a D-Bus error
- `Unknown button code` warnings no longer fire for controls that are valid but simply unbound in the active profile

Happy to help with anything on the upstream side.

cc @Compile-Time

---
GitHub: https://github.com/NixOS/nixpkgs/issues/546943
