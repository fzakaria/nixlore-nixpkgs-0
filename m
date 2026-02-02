From: "voidarclabs" <voidarclabs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Davinci resolve: Causes wedge and system hang on newer 9000 series AMD cards
Date: Mon, 02 Feb 2026 21:01:20 +0000
Message-ID: <486383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/486383
X-GitHub-Login: voidarclabs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Upon adding `davinci-resolve` to system packages, and attempting to launch it, no window appears. Instead, the system hangs and has to be manually reset using the physical case button. Changing to another tty has no effect,

### Steps to reproduce

1. Use a card with RDNA 4 (I have an RX 9060 XT), enable hardware.graphics and add `rocmPackages.clr.icd` as instructed in the docs
2. Install the latest version of davinci resolve
3. Attempt to launch davinci, but be met with a system hang

### Expected behaviour

Davinci runs and uses the system gpu as expected

### Screenshots

_No response_

### Relevant log output

```console
WARNING: radv is not a conformant Vulkan implementation, testing use only.
WARNING: radv is not a conformant Vulkan implementation, testing use only.
NetworkManager-dispatcher.service: Deactivated successfully.
NetworkManager-dispatcher.service: Consumed 41ms CPU time, 13.5M memory peak, 7.9M read from disk.
systemd-hostnamed.service: Deactivated successfully.
Saving subscriptions.conf...
Contacted time server [2a01:7e00::f03c:94ff:fee2:a96e]:123 (2.nixos.pool.ntp.org).
Initial clock synchronization to Mon 2026-02-02 20:34:53.166943 GMT.
logtail: upload succeeded after 1 failures and 34s
Started kitty child process: 1896 launched by: 1877.
process 'store/wq43l4jv2cw2yjg8kwb5a2n2bzxymal3-davinci-resolve-studio-20.2.3/bin/resolve' started with executable stack
warning: `resolve' uses wireless extensions which will stop working for Wi-Fi 7 hardware; use nl80211
Realtime error: Could not get pidns for pid 1974: pidns required but no pidfd provided
Realtime error: Could not get pidns for pid 1974: pidns required but no pidfd provided
Realtime error: Could not get pidns for pid 1974: pidns required but no pidfd provided
Realtime error: Could not get pidns for pid 1974: pidns required but no pidfd provided
Realtime error: Could not get pidns for pid 1974: pidns required but no pidfd provided
Realtime error: Could not get pidns for pid 1974: pidns required but no pidfd provided
Attribute Qt::AA_ShareOpenGLContexts must be set before QCoreApplication is created.
UiCss::Parser - Failed to load file  ":/Stylesheet/FairlightWidgets"
Realtime error: Could not get pidns for pid 2472: pidns required but no pidfd provided
Realtime error: Could not get pidns for pid 2472: pidns required but no pidfd provided
Realtime error: Could not get pidns for pid 2472: pidns required but no pidfd provided
Realtime error: Could not get pidns for pid 2472: pidns required but no pidfd provided
Realtime error: Could not get pidns for pid 2472: pidns required but no pidfd provided
Realtime error: Could not get pidns for pid 2472: pidns required but no pidfd provided
amdgpu 0000:09:00.0: amdgpu: Dumping IP State
amdgpu 0000:09:00.0: amdgpu: Dumping IP State Completed
amdgpu 0000:09:00.0: amdgpu: [drm] AMDGPU device coredump file has been created
amdgpu 0000:09:00.0: amdgpu: [drm] Check your /sys/class/drm/card1/device/devcoredump/data
amdgpu 0000:09:00.0: amdgpu: ring comp_1.1.0 timeout, signaled seq=78, emitted seq=82
amdgpu 0000:09:00.0: amdgpu:  Process GUI Thread pid 2472 thread resolve:cs0 pid 2532
amdgpu 0000:09:00.0: amdgpu: Starting comp_1.1.0 ring reset
amdgpu 0000:09:00.0: amdgpu: reset compute queue (1:1:0)
amdgpu 0000:09:00.0: amdgpu: [gfxhub] page fault (src_id:0 ring:32 vmid:0 pasid:0)
amdgpu 0000:09:00.0: amdgpu:   in page starting at address 0x0000000000000000 from client 10
amdgpu 0000:09:00.0: amdgpu: GCVM_L2_PROTECTION_FAULT_STATUS:0x00040A40
amdgpu 0000:09:00.0: amdgpu:     Faulty UTCL2 client ID: CPC (0x5)
amdgpu 0000:09:00.0: amdgpu:     MORE_FAULTS: 0x0
amdgpu 0000:09:00.0: amdgpu:     WALKER_ERROR: 0x0
amdgpu 0000:09:00.0: amdgpu:     PERMISSION_FAULTS: 0x4
amdgpu 0000:09:00.0: amdgpu:     MAPPING_ERROR: 0x0
amdgpu 0000:09:00.0: amdgpu:     RW: 0x1
amdgpu 0000:09:00.0: amdgpu: Ring comp_1.1.0 reset succeeded
amdgpu 0000:09:00.0: [drm] device wedged, but recovered through reset
/etc/udev/rules.d/99-local.rules:1 Unknown group 'plugdev', ignoring.
amdgpu 0000:09:00.0: amdgpu: Dumping IP State
amdgpu 0000:09:00.0: amdgpu: Dumping IP State Completed
amdgpu 0000:09:00.0: amdgpu: [drm] AMDGPU device coredump file has been created
amdgpu 0000:09:00.0: amdgpu: [drm] Check your /sys/class/drm/card1/device/devcoredump/data
amdgpu 0000:09:00.0: amdgpu: ring comp_1.1.0 timeout, signaled seq=80, emitted seq=82
amdgpu 0000:09:00.0: amdgpu:  Process GUI Thread pid 2472 thread resolve:cs0 pid 2532
amdgpu 0000:09:00.0: amdgpu: Starting comp_1.1.0 ring reset
amdgpu 0000:09:00.0: amdgpu: reset compute queue (1:1:0)
amdgpu 0000:09:00.0: amdgpu: Ring comp_1.1.0 reset succeeded
amdgpu 0000:09:00.0: [drm] device wedged, but recovered through reset
/etc/udev/rules.d/99-local.rules:1 Unknown group 'plugdev', ignoring.
amdgpu 0000:09:00.0: amdgpu: Dumping IP State
amdgpu 0000:09:00.0: amdgpu: Dumping IP State Completed
amdgpu 0000:09:00.0: amdgpu: [drm] AMDGPU device coredump file has been created
amdgpu 0000:09:00.0: amdgpu: [drm] Check your /sys/class/drm/card1/device/devcoredump/data
amdgpu 0000:09:00.0: amdgpu: ring gfx_0.0.0 timeout, signaled seq=16596, emitted seq=16599
amdgpu 0000:09:00.0: amdgpu:  Process GUI Thread pid 2472 thread resolve:cs0 pid 2532
amdgpu 0000:09:00.0: amdgpu: Starting gfx_0.0.0 ring reset
amdgpu 0000:09:00.0: amdgpu: Ring gfx_0.0.0 reset succeeded
amdgpu 0000:09:00.0: [drm] device wedged, but recovered through reset
/etc/udev/rules.d/99-local.rules:1 Unknown group 'plugdev', ignoring.
amdgpu 0000:09:00.0: amdgpu: Dumping IP State
amdgpu 0000:09:00.0: amdgpu: Dumping IP State Completed
amdgpu 0000:09:00.0: amdgpu: [drm] AMDGPU device coredump file has been created
amdgpu 0000:09:00.0: amdgpu: [drm] Check your /sys/class/drm/card1/device/devcoredump/data
amdgpu 0000:09:00.0: amdgpu: ring gfx_0.0.0 timeout, signaled seq=16604, emitted seq=16606
amdgpu 0000:09:00.0: amdgpu:  Process GUI Thread pid 2472 thread resolve:cs0 pid 2532
amdgpu 0000:09:00.0: amdgpu: Starting gfx_0.0.0 ring reset
amdgpu 0000:09:00.0: amdgpu: Ring gfx_0.0.0 reset succeeded
amdgpu 0000:09:00.0: [drm] device wedged, but recovered through reset
/etc/udev/rules.d/99-local.rules:1 Unknown group 'plugdev', ignoring.
```

### Additional context

Davinci worked fine before updating beyond nixpkgs 25.11. I need to be on the unstable branch for the dev work I do, so downgrading is not really an option. Older versions also do not launch, I have tried 20.2.1 and 20.2.3, with the same result.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.6, NixOS, 26.05 (Yarara), 26.05.20260121.88d3861`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - channels(root): `"nixos-25.11"`
 - nixpkgs: `/nix/store/m6ji2a8jp7w4ck7vvrjh4grs4p3n7r26-source`

### Notify maintainers

@amarshall @orivej @XBagon

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/486383
