From: "josefbachmann" <josefbachmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?sway_1.11_crashes_(SIGABRT)_every_1=E2=80=932_minutes_after_nix?= =?utf-8?q?pkgs_bump_to_libdrm_2.4.133?=
Date: Tue, 26 May 2026 07:50:53 +0000
Message-ID: <524354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/524354
X-GitHub-Login: josefbachmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

After updating `flake.lock` to nixpkgs `29916453413845e54a65b8a1cf996842300cd299` (2026-05-23), sway 1.11 crashes with `SIGABRT` within minutes of any login, dumping the user back to the TTY login. A fresh login immediately starts a new sway which then crashes again the same way, in a tight loop.

The only version change in sway's dependency closure between the working and broken generations is **libdrm 2.4.131 → 2.4.133**. sway 1.11, wlroots 0.19.3, mesa-libgbm 26.0.3, seatd 0.9.3 and libinput 1.31.1 are unchanged in version — only rebuilt against the new libdrm.

The crash signature is identical on every occurrence and matches the wlroots libseat-during-teardown bug class (see related issues below).


### Steps to reproduce

1. NixOS 26.05 (unstable) on AMD GPU, sway as compositor, seatd (libseat) backend.
2. Update `flake.lock` to nixpkgs rev `29916453413845e54a65b8a1cf996842300cd299` and rebuild.
3. Log in to sway. Use the desktop normally (open a terminal, switch workspaces).
4. Within ~1–2 minutes sway aborts and the wayland session terminates.

### Expected behaviour

sway runs stably (as it did on the prior generation with libdrm 2.4.131).

### Screenshots

_No response_

### Relevant log output

```console
#0  __pthread_kill_implementation        (libc.so.6)
#1  raise                                (libc.so.6)
#2  abort                                (libc.so.6)
#3  __assert_fail_base.cold              (libc.so.6)
#4  wlr_backend_finish.cold              (libwlroots-0.19.so)
#5  multi_backend_destroy                (libwlroots-0.19.so)
#6  wl_signal_emit_mutable               (libwayland-server.so.0)
#7  wlr_backend_finish                   (libwlroots-0.19.so)
#8  backend_destroy.part.0               (libwlroots-0.19.so)
#9  wl_signal_emit_mutable               (libwayland-server.so.0)
#10 wlr_session_destroy                  (libwlroots-0.19.so)
#11 libseat_event                        (libwlroots-0.19.so)
```

### Additional context

Reproduces at least 5 times in ~6 minutes in the journal; identical trace every time.

## Diagnosis
Comparison of `nix-store -q --requisites` on the working (gen 493) and broken (gen 494) `sway-1.11` derivations:

| Package | Before (working) | After (broken) |
|---|---|---|
| sway | 1.11 | 1.11 |
| wlroots | 0.19.3 | 0.19.3 |
| mesa-libgbm | 26.0.3 | 26.0.3 |
| seatd | 0.9.3 | 0.9.3 |
| libinput | 1.31.1 | 1.31.1 |
| **libdrm** | **2.4.131** | **2.4.133** |

libdrm is the only version change. Everything else has a new store hash only because it was rebuilt against the new libdrm.

The stack trace points at the known wlroots/libseat teardown-race bug class — see related issues. The libdrm bump appears to change DRM device-release timing enough to trigger the abort path reliably.


## Workaround

`nixos-rebuild switch --rollback` to the previous generation (libdrm 2.4.131) makes sway stable again.

### System metadata

```
nixos-version: 26.05.20260515.d233902 (Yarara)  [previous generation, working]
                26.05.20260523.64c08a7         [broken generation]
nixpkgs rev (working): da5ad661ba4e5ef59ba743f0d112cbc30e474f32
nixpkgs rev (broken):  29916453413845e54a65b8a1cf996842300cd299
kernel: 7.0.10
GPU: AMD (PCI vendor 0x1002)
sway: 1.11
wlroots: 0.19.3
libdrm: 2.4.133 (broken) / 2.4.131 (working)
session backend: libseat → seatd 0.9.3
```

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
GitHub: https://github.com/NixOS/nixpkgs/issues/524354
