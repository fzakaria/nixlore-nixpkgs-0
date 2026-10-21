From: "guttermonk" <guttermonk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/luks: passphrase prompt can be painted before the keyboard is usable, silently losing the first keystrokes
Date: Wed, 21 Oct 2026 03:16:33 +0000
Message-ID: <576661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/576661
X-GitHub-Login: guttermonk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Problem

On a machine whose root device enumerates faster than its keyboard — in practice any NVMe root with a USB-attached (including internal USB) keyboard — the LUKS passphrase prompt in a systemd initrd appears **before the keyboard can produce key events**. Keys pressed in that window are silently lost.

On this machine (MacBookAir6,2, internal Apple keyboard on xhci, NVMe root, `boot.initrd.systemd.enable = true`, no plymouth) the window is reproducibly ~830 ms, which is almost exactly the time it takes a human to see a prompt and press the first key. The practical result is that the first character of the passphrase is dropped on essentially every boot, the passphrase is rejected, and it has to be retyped. It feels like the keyboard needs "waking up".

Two consecutive boots, monotonic seconds, from `journalctl -b -o short-monotonic`:
```
boot A     boot B
2.254      2.342    fbcon: Taking over console          <- prompt visible from here
2.768      2.826    systemd-tty-ask-password-agent:
                    Starting password query on /dev/tty1   <- prompt PAINTED
3.353      3.412    usb 1-5: new full-speed USB device number 4 using xhci_hcd
3.501      3.569    input: Apple Internal Keyboard / Trackpad as .../input1
3.613      3.649    apple 0003:05AC:0291.0004: ... USB HID v1.10 Keyboard
                                                        <- keyboard USABLE
```
Dead window: 845 ms and 823 ms. Deterministic, not intermittent — the root device is PCIe NVMe and present by ~2.7 s, while the keyboard needs `xhci_pci`, then sequential hub port enumeration, then the HID driver to bind. The disk wins every time.

Not a termios flush: in systemd v260 `src/shared/ask-password-api.c`, `ask_password_tty()` has only `tcsetattr(..., TCSANOW, ...)` at lines 829 and 965 and no `tcflush`/`TCSAFLUSH`/`TCSADRAIN` at all, so nothing buffered is discarded. The keypress is lost because no input device exists yet to generate an event from it.

### Why file this here as well as upstream

I'm also reporting the underlying ordering gap to systemd, where I think the real fix belongs — the password agent should not paint an interactive prompt before input is possible, and udev already computes `ID_INPUT_KEYBOARD`. I'll link that issue here once it's filed.

But nixpkgs already owns initrd generation and the `boot.initrd.luks.*` surface, this is cheap to express here, and users currently have no supported way to fix it at all — the only remedy is hand-authoring a systemd unit plus a drop-in against a systemd-shipped unit, which is well past what a NixOS user should need to do to type their own passphrase. A NixOS option would help people now regardless of what upstream decides.

Related: #297538 (open) is the more severe end of the same family — keyboard entirely non-functional at the prompt rather than losing one character.

### Proposed option
```nix
boot.initrd.luks.waitForKeyboard = true;   # or an attrset, see below
```
Semantics: before the console password agent paints a prompt, wait (bounded) for an input device capable of producing key events. Default `false` to avoid changing anyone's boot, though a case could be made for defaulting it on when `boot.initrd.systemd.enable && luks.devices != {}`, since the only cost on a fast-keyboard machine is a sysfs check that succeeds immediately.

Arguably this belongs on the ask-password side rather than under `luks`, since it applies to any initrd password prompt (`boot.initrd.systemd.askPassword.waitForKeyboard`, say). I don't have a strong preference and will follow whatever maintainers consider the right home. Relevant code is `nixos/modules/system/boot/luksroot.nix` (`stage1Crypttab`, around line 590) for the systemd-initrd path.

### Reference implementation

This is what I'm running, generalised away from my specific hardware. It's deliberately a poller rather than a udev/`.device`-unit dependency: device unit names are per-device so they can't be named statically, and a udev rule that pulls in a target races against an agent that may already have started.
```nix
boot.initrd.systemd.services.wait-for-keyboard = {
  description = "Wait for a usable keyboard before any passphrase prompt";
  # The keyboard only appears once udev has autoloaded its HID driver off the
  # modalias, so this needs a live udevd to race against.
  after = [ "systemd-udevd.service" ];
  wants = [ "systemd-udevd.service" ];
  before = [ "systemd-ask-password-console.service" "shutdown.target" ];
  conflicts = [ "shutdown.target" ];
  # Started early so the wait overlaps the rest of the initrd rather than
  # being serialised behind it.
  wantedBy = [ "initrd.target" ];
  unitConfig.DefaultDependencies = false;
  serviceConfig = { Type = "oneshot"; RemainAfterExit = true; };
  script = ''
    set -uo pipefail
    deadline=50  # 100 ms polls; give up and prompt anyway after 5 s

    have_keyboard() {
      for dev in /sys/class/input/input*; do
        [ -r "$dev/capabilities/key" ] || continue
        # capabilities/key is a hex bitmap, most significant word first. The
        # last word covers key codes 0-63 -- the letters and digits. Lid
        # switches, power buttons and touchpads report 0 there; only something
        # that can actually type has it set.
        caps=$(cat "$dev/capabilities/key")
        case "''${caps##* }" in
          "" | 0) continue ;;
          *) return 0 ;;
        esac
      done
      return 1
    }

    waited=0
    while ! have_keyboard; do
      if [ "$waited" -ge "$deadline" ]; then
        echo "no keyboard after $((deadline / 10))s, prompting anyway"
        exit 0
      fi
      sleep 0.1
      waited=$((waited + 1))
    done
    echo "keyboard ready after $((waited * 100))ms"
  '';
};

# Drop-in, so systemd's own ExecStart survives.
boot.initrd.systemd.services.systemd-ask-password-console = {
  overrideStrategy = "asDropin";
  after = [ "wait-for-keyboard.service" ];
  wants = [ "wait-for-keyboard.service" ];
};
```
Notes for whoever implements this properly:

- `Wants=` rather than `Requires=`, and the script always exits 0, so a machine with no keyboard still reaches the prompt — it just waits out the timeout first. Headless and serial-console systems must not regress, which is the main reason for the bounded deadline.
- The drop-in needs `overrideStrategy = "asDropin"`. `systemd-ask-password-console.service` is in the initrd's `upstreamUnits` list, so `asDropinIfExists` happens to do the right thing too, but being explicit guards against the unit's `ExecStart` being replaced rather than extended.
- Two assignments to `boot.initrd.kernelModules` inside one attrset is an eval error, not a list merge — worth knowing if this lands near an existing declaration.

### Trap: "wait for any keyboard" is not actually sufficient

The snippet above waits for any input device with letter keys, which is a large improvement over not waiting and is probably the right default. But it is not airtight, and I'd rather surface that than have it discovered later:

- **A YubiKey satisfies the test.** It registers as an HID keyboard with a full letter-key bitmap (`fffffffffffffffe` in the last word, identical to the real keyboard) and on this machine enumerated roughly **700 ms before** the internal keyboard. With one plugged in, the generic check is satisfied early and the fix accomplishes almost nothing. udev's `ID_INPUT_KEYBOARD` doesn't distinguish it either.
- **Touchpads can share the keyboard's USB IDs.** The `bcm5974` trackpad here reports the same vendor:product `05ac:0291` as the keyboard, so filtering on IDs alone is not enough — the bitmap test is what excludes it (last word `0`).

So an exact fix needs a device filter. What I run locally matches vendor:product `05ac:0291` *and* requires the letter-key bitmap, which excludes both the YubiKey and the trackpad. Suggestion for the option: accept `true` for the generic "any device with letter keys" behaviour, and optionally a list of `vendor:product` pairs for people who need it exact:
```nix
boot.initrd.luks.waitForKeyboard = {
  enable = true;
  timeout = 5;                      # seconds, then prompt anyway
  devices = [ "05ac:0291" ];        # optional; default = any device with letter keys
};
```
### Measured result

| | stock | with barrier | + `xhci_pci`/`usbhid`/`hid_apple` in `boot.initrd.kernelModules` |
|---|---|---|---|
| keyboard usable | 3.613 s | 3.408 s | 2.989 / 2.997 s |
| prompt painted | 2.768 s | 3.464 s | 3.054 / 3.070 s |
| **gap** | **−845 ms** (prompt first) | **+56 ms** | **+65 / +73 ms** (keyboard first) |
| logged wait | — | 1300 ms | 900 / 900 ms |

The gap flips sign, so the prompt now reliably follows the keyboard, and the first keystroke lands. Total boot time is unchanged — the boot was already blocked on a human typing.

Separately, moving the keyboard's probe chain from `availableKernelModules` (loaded on udev coldplug) into `boot.initrd.kernelModules` (force-loaded by `systemd-modules-load` at ~1.95 s) cut the measured wait from 1300 ms to 900 ms across two boots, reproducibly. `xhci_pci` is the one that matters, since the whole USB enumeration chain hangs off it. That's a pure latency win and not required for correctness, but it might be worth a note in the option's documentation.

### Environment

- NixOS unstable 26.05.20261008.7c8764b, systemd 260.5, kernel 6.12.112, x86_64
- MacBookAir6,2 — internal Apple keyboard `05ac:0291` on xhci, driver `hid-apple`
- LUKS2 root with passphrase keyslot, no TPM/FIDO2 enrolment
- `boot.initrd.systemd.enable = true`, `console.earlySetup = true`, no plymouth
- Console on simpledrm/fbcon during initrd (i915 loads much later in stage 2)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/576661
