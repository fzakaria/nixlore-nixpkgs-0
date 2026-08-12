From: "mathkimchi" <mathkimchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Touchpad acting as mouse after suspend
Date: Wed, 12 Aug 2026 07:26:01 +0000
Message-ID: <551770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/551770
X-GitHub-Login: mathkimchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

Gestures work normally after a reboot, but after a suspend, all touchpad gestures (including scroll) stop working. Additionally, I have disabled tap to click on Niri, which again acts as expected right after a reboot but after suspend, tapping incorrectly clicks.

Looking at the logs, I believe this is caused by the laptop thinking the touchpad is a mouse for some reason after suspend.

Similar to #22894 or #229405 which also mention touchpad acting differently after suspend, but not in this way.

### Steps to reproduce

This consistently happens on my system after every suspend. I am on a System 76 Lemur Pro laptop on Niri with Dank Material Shell. My configuration works on my other laptop.

### Expected behaviour

Like my other laptop and before suspending, gestures should be recognized and tap should not be click.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

Relevant devices: event5 is mouse (I don't have a mouse connected) and event6 is touchpad.

 `sudo libinput list-devices`
```log
Device:                  FTCS1000:01 2808:0241 Mouse
Kernel:                  /dev/input/event5
Id:                      i2c:2808:0241
Group:                   5
Seat:                    seat0, default
Capabilities:            pointer
Tap-to-click:            n/a
Tap-and-drag:            n/a
Tap button map:          n/a
Tap drag lock:           n/a
Left-handed:             disabled
Nat.scrolling:           disabled
Middle emulation:        n/a
Calibration:             n/a
Scroll methods:          button
Scroll button:           BTN_RIGHT
Scroll button lock:      disabled
Click methods:           none
Clickfinger button map:  n/a
Disable-w-typing:        n/a
Disable-w-trackpointing: n/a
Accel profiles:          flat *adaptive custom
Rotation:                0.0
Area rectangle:          n/a

Device:                  FTCS1000:01 2808:0241 Touchpad
Kernel:                  /dev/input/event6
Id:                      i2c:2808:0241
Group:                   5
Seat:                    seat0, default
Size:                    101x61mm
Capabilities:            pointer gesture
Tap-to-click:            disabled
Tap-and-drag:            enabled
Tap button map:          left/right/middle
Tap drag lock:           disabled
Left-handed:             disabled
Nat.scrolling:           disabled
Middle emulation:        disabled
Calibration:             n/a
Scroll methods:          *two-finger edge
Scroll button:           n/a
Scroll button lock:      n/a
Click methods:           *button-areas clickfinger
Clickfinger button map:  left/right/middle
Disable-w-typing:        enabled
Disable-w-trackpointing: enabled
Accel profiles:          flat *adaptive custom
Rotation:                n/a
Area rectangle:          n/a
```
Before suspend:
- `sudo libinput debug-events --device /dev/input/event5` (mouse) says no events other than `DEVICE_ADDED`
- `event6` (touchpad) shows:
  - `GESTURE_HOLD_BEGIN` and `GESTURE_HOLD_END` on tap and moving
  - `POINTER_MOTION` when I move stuff with one finger
  - `POINTER_SCROLL_FINGER` on scroll
  - `POINTER_BUTTON` on click

After suspend:
- `event5` mouse events:
  - `POINTER_MOTION` on when I move with one or multiple fingers (doesn't differentiate move vs scroll)
  - `POINTER_BUTTON` on click
  - Nothing on tap
- `event6` touchpad is just the DEVICE_ADDED event

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.44, NixOS, 26.05 (Yarara), 26.05.20260811.70cc455`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"nixos-26.05"`
 - nixpkgs: `/nix/store/b0l3b80vwcll1iscnx7f1grribwd1519-source`

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/551770
