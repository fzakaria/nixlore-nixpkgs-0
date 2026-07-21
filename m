From: "bramd" <bramd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] brltty: initrd support; optional bluetooth/python/tcl
Date: Tue, 21 Jul 2026 22:43:32 +0000
Message-ID: <544358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544358
X-GitHub-Login: bramd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two related changes: make BRLTTY's heavy optional dependencies actually optional, then use that to run BRLTTY in the initrd.

### `brltty: make bluetooth, python and tcl support optional`

BRLTTY's closure is **374 MiB**, almost none of which is BRLTTY itself (`$out` is ~5 MiB). It is dominated by references pulled in by features that are not always wanted:

| Reference | Size | Pulled in by |
|---|---|---|
| python3 | 208 MiB | installed bindings + `latex-access.ctb`, an executable contraction table implemented in Python |
| bluez | 163 MiB | `libbluetooth` (drags in libical, icu4c, dbus) |
| tcl | | installed bindings |

This adds `bluetoothSupport`, `pythonSupport` and `tclSupport`, mirroring the package's existing `alsaSupport`/`systemdSupport` toggles. Defaults are unchanged. With all three off, `bin/brltty` and the drivers reference nothing but glibc (measured: 137 MiB closure, entirely from the systemd/udev/helper-script files, none of which the initrd copies).

`--disable-python-bindings` also requires removing `latex-access.ctb`, since it is a Python program and would otherwise keep a dangling python3 reference.

### `nixos/brltty: add initrd support`

Adds `services.brltty.initrd.enable`, which runs BRLTTY inside the initrd so a braille display works during early boot and — the real motivation — **in the initrd emergency shell**, where a blind user otherwise has no way to tell what went wrong (e.g. a root filesystem that fails to mount).

It **defaults to enabled** whenever `services.brltty.enable` is on — a braille user who turns BRLTTY on almost always wants it as early as possible. Nothing in-tree sets `services.brltty.enable`, so no profiles or images are affected.

Only `bin/brltty`, the drivers and the tables are copied in via file-level `storePaths` (the same approach as `initrd-ssh`/`initrd-openvpn`), and the default package disables everything not needed there, so those files reference only glibc. **A minimal initrd grows from 28M to 29M.**

Four details are load-bearing, found by testing on real hardware (HumanWare Brailliant BI 40X; the last one by @LeonarddeR on an APH Mantis Q40):

* `/run` is mounted `nodev`, and `/dev/bus/usb` is not populated this early, so BRLTTY falls back to mounting its own usbfs and must be able to create device nodes. A `dev`-capable submount at `/run/brltty` fixes this; without it BRLTTY never reaches the display no matter how long it probes.
* The service is also `wantedBy` `emergency.target` and `rescue.target`. `initrd.target` is never reached when booting into those — precisely the situations this exists for.
* BRLTTY is stopped with `-C` before switch-root, so the booted system's instance can claim the display.
* BRLTTY starts quietly (`BRLTTY_QUIET`). It only acts on SIGTERM once a message has left the display, so its 4 s start-up banner delayed switch-root, and a key press during the banner holds it indefinitely. `TimeoutStopSec = 5s` caps the wait for any other held message.

The design follows BRLTTY's own dracut module (`Initramfs/Dracut` in the source tarball): screen driver `lx`, speech disabled, braille keyboard input enabled, and `uinput` as the only default kernel module (BRLTTY injects keystrokes through it). The initrd package is built without udev and so without hidraw support, so USB displays, HID ones included, are driven through usbfs and need no `usbhid`/`hid_generic`. Braille-display USB modules can't be left to `boot.initrd.availableKernelModules`, because `nixos-generate-config` only detects USB mass-storage and HID *boot-keyboard* devices, and a braille display is neither; USB-serial displays likewise need their converter's driver added explicitly, which the option documents.

### Testing

- `brltty` builds on x86_64-linux, default and with the new flags in all combinations.
- Built a NixOS initrd with `services.brltty.initrd.enable` on and off: 29M vs 28M, brltty present in the initrd derivation.
- The initrd service itself (display binding, keyboard input, `-C` handoff at switch-root) was verified on real hardware during development; the equivalent config runs on my laptop.
- @LeonarddeR also tested it on aarch64-linux (Raspberry Pi 5, APH Mantis Q40), which is where the quiet-start fix came from.

No automated NixOS test is included. Exercising the braille path would mean emulating a display via QEMU's `-chardev braille`, which is served by QEMU's own BrlAPI — built from the very package under test — so such a test would be largely circular. `nixpkgs-review` was not run locally: any change to `brltty` rebuilds `qemu` (BrlAPI) and therefore every NixOS test, which is also why this targets `staging-nixos`.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux (by @LeonarddeR)
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [x] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

Disclosure per the automation/AI policy: these changes and this pull request summary were prepared with Claude Code (Claude Opus 4.8, `claude-opus-4-8`). Both commits carry the required `Assisted-by:` trailer; the review follow-up was done with Claude Opus 5.5 (`claude-opus-5-5`). I have reviewed the diff and verified the behaviour, including on real hardware.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage
[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/544358
base-commit: d5712ce922fcdb9fb305d70ee23490cfb728aeb9
