From: "WaffleLapkin" <WaffleLapkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: niri: doesn't start after updating to `26.11.20261001`
Date: Mon, 19 Oct 2026 00:13:30 +0000
Message-ID: <575803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/575803
X-GitHub-Login: WaffleLapkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

After updating from `26.11.20260919.20b1ddd` to `26.11.20261001.c56305b` niri does not start anymore (updating to the most recent version at the time of writing doesn't solve the issue either).

Specifically, when starting niri from GDM the screen stays gray forever, as if niri hanged before ever updating the screen. Starting from a tty with `niri-session` (or `niri --session` or `niri`) has a similar effect in freezing the screen.

Errors from the log seem to suggest that niri can't intialize a renderer / can't access the GPU for some reason.

### Steps to reproduce

1. Use the nixos configuration from https://github.com/WaffleLapkin/nixos/commit/903cbf989e9a12d7c03cc9fb2fffda86e15e64ee for host `polaris`
2. try to start `niri` (either via GDM or from a tty)
3. observe that the screen freezes

(unfortunately I haven't yet had time to minimize this issue and my config contains a ton of unrelated things...)

### Minimal reproducer

```nix

```

### Expected behaviour

Niri starts as normal, as before the update.

### Screenshots

_No response_

### Relevant log output

```console
Oct 19 01:44:13 polaris systemd[13307]: Starting A scrollable-tiling Wayland compositor...
Oct 19 01:44:13 polaris niri[13472]: 2026-10-18T23:44:13.948320Z  INFO niri: starting version 26.04 (12de51d)
Oct 19 01:44:13 polaris niri[13472]: 2026-10-18T23:44:13.953561Z DEBUG niri_config: loaded config from "/home/wffl/.config/niri/config.kdl"
Oct 19 01:44:14 polaris niri[13472]: 2026-10-18T23:44:14.162489Z  INFO niri::backend::tty: using as the render node: "/dev/dri/renderD128"
Oct 19 01:44:14 polaris niri[13472]: 2026-10-18T23:44:14.205117Z DEBUG niri::backend::tty: adding device: 57857 "/dev/dri/card1"
Oct 19 01:44:14 polaris niri[13472]: 2026-10-18T23:44:14.205156Z DEBUG niri::backend::tty: this is the primary node
Oct 19 01:44:14 polaris niri[13472]: MESA-LOADER: failed to open dri: /nix/store/l8si8gnvvq93yzms1jsgh5aixyf9rl5x-glibc-2.42-67/lib/libm.so.6: version `GLIBC_2.43' not found (required by /nix/store/v8v8s62p2xbqq80mjc5wmr4sk15xm8iz-mesa-26.2.3/lib/libgallium-26.2.3.so) (search paths /run/opengl-driver/lib/gbm, suffix _gbm)
Oct 19 01:44:14 polaris niri[13472]: 2026-10-18T23:44:14.210086Z  WARN niri::backend::tty: error adding primary node device, display-only devices may not work: No such file or directory (os error 2)
Oct 19 01:44:14 polaris niri[13472]: 2026-10-18T23:44:14.210103Z DEBUG niri::backend::tty: adding device: 57856 "/dev/dri/card0"
Oct 19 01:44:14 polaris niri[13472]: 2026-10-18T23:44:14.238649Z DEBUG niri::backend::tty: failed to initialize renderer, falling back to primary gpu: None of the following EGL extensions is supported by the underlying EGL implementation, at least one is required: ["EGL_EXT_device_query"]
Oct 19 01:44:14 polaris niri[13472]: 2026-10-18T23:44:14.238794Z  WARN niri::backend::tty: error adding device: no allocator available for device
Oct 19 01:44:14 polaris niri[13472]: 2026-10-18T23:44:14.238820Z  INFO niri: listening on Wayland socket: wayland-1
Oct 19 01:44:14 polaris niri[13472]: 2026-10-18T23:44:14.238823Z  INFO niri: IPC listening on: /run/user/1000/niri.wayland-1.13472.sock
Oct 19 01:44:14 polaris niri[13472]: 2026-10-18T23:44:14.248630Z  INFO niri: listening on X11 socket: :0
Oct 19 01:44:14 polaris systemd[13307]: Started A scrollable-tiling Wayland compositor.
Oct 19 01:44:15 polaris niri[13472]: 2026-10-18T23:44:15.969475Z  WARN niri::backend::tty: error doing early import: Error::DeviceMissing
Oct 19 01:44:16 polaris niri[13472]: 2026-10-18T23:44:16.091854Z  WARN niri::backend::tty: error doing early import: Error::DeviceMissing
Oct 19 01:44:16 polaris niri[13472]: 2026-10-18T23:44:16.098313Z  WARN niri::backend::tty: error doing early import: Error::DeviceMissing
Oct 19 01:44:16 polaris niri[13472]: 2026-10-18T23:44:16.100086Z  WARN niri::backend::tty: error doing early import: Error::DeviceMissing
Oct 19 01:44:16 polaris niri[13472]: 2026-10-18T23:44:16.139550Z  WARN niri::handlers::layer_shell: no output for new layer surface, closing
Oct 19 01:44:16 polaris niri[13472]: 2026-10-18T23:44:16.139595Z  WARN niri::backend::tty: error doing early import: Error::DeviceMissing
Oct 19 01:44:16 polaris niri[13472]: 2026-10-18T23:44:16.139612Z  WARN niri::handlers::layer_shell: no output for new layer surface, closing
Oct 19 01:44:16 polaris niri[13472]: 2026-10-18T23:44:16.139621Z  WARN niri::backend::tty: error doing early import: Error::DeviceMissing
Oct 19 01:44:16 polaris niri[13472]: 2026-10-18T23:44:16.143594Z  WARN niri::backend::tty: error doing early import: Error::DeviceMissing
Oct 19 01:44:16 polaris niri[13472]: 2026-10-18T23:44:16.143652Z  WARN niri::backend::tty: error doing early import: Error::DeviceMissing
Oct 19 01:44:16 polaris niri[13472]: 2026-10-18T23:44:16.334872Z  WARN niri::handlers::layer_shell: no output for new layer surface, closing
Oct 19 01:44:16 polaris niri[13472]: 2026-10-18T23:44:16.334918Z  WARN niri::backend::tty: error doing early import: Error::DeviceMissing
Oct 19 01:44:16 polaris niri[13472]: 2026-10-18T23:44:16.335052Z  WARN niri::backend::tty: error doing early import: Error::DeviceMissing
Oct 19 01:44:17 polaris niri[13472]: 2026-10-18T23:44:17.596349Z  WARN niri::handlers::layer_shell: no output for new layer surface, closing
Oct 19 01:44:17 polaris niri[13472]: 2026-10-18T23:44:17.596388Z  WARN niri::backend::tty: error doing early import: Error::DeviceMissing
Oct 19 01:44:17 polaris niri[13472]: 2026-10-18T23:44:17.596501Z  WARN niri::backend::tty: error doing early import: Error::DeviceMissing
Oct 19 01:44:24 polaris niri[13472]: 2026-10-18T23:44:24.732914Z  WARN niri::handlers::layer_shell: no output for new layer surface, closing
Oct 19 01:44:24 polaris niri[13472]: 2026-10-18T23:44:24.732955Z  WARN niri::backend::tty: error doing early import: Error::DeviceMissing
Oct 19 01:44:24 polaris niri[13472]: 2026-10-18T23:44:24.733062Z  WARN niri::backend::tty: error doing early import: Error::DeviceMissing
Oct 19 01:44:33 polaris niri[13472]: 2026-10-18T23:44:33.183766Z  WARN niri::handlers::layer_shell: no output for new layer surface, closing
Oct 19 01:44:33 polaris niri[13472]: 2026-10-18T23:44:33.183804Z  WARN niri::backend::tty: error doing early import: Error::DeviceMissing
Oct 19 01:44:33 polaris niri[13472]: 2026-10-18T23:44:33.183953Z  WARN niri::backend::tty: error doing early import: Error::DeviceMissing
Oct 19 01:44:46 polaris niri[13472]: 2026-10-18T23:44:46.906787Z  WARN niri::handlers::layer_shell: no output for new layer surface, closing
Oct 19 01:44:46 polaris niri[13472]: 2026-10-18T23:44:46.907058Z  WARN niri::backend::tty: error doing early import: Error::DeviceMissing
Oct 19 01:44:46 polaris niri[13472]: 2026-10-18T23:44:46.907403Z DEBUG niri::backend::tty: device changed: 57857
Oct 19 01:44:46 polaris niri[13472]: 2026-10-18T23:44:46.907440Z  WARN niri::backend::tty: unknown device; trying to add
Oct 19 01:44:46 polaris niri[13472]: 2026-10-18T23:44:46.907443Z DEBUG niri::backend::tty: adding device: 57857 "/dev/dri/card1"
Oct 19 01:44:46 polaris niri[13472]: 2026-10-18T23:44:46.907451Z DEBUG niri::backend::tty: this is the primary node
Oct 19 01:44:46 polaris niri[13472]: 2026-10-18T23:44:46.907756Z  WARN niri::backend::tty: error adding device: Failed to open device: Invalid argument (os error 22)
Oct 19 01:44:46 polaris niri[13472]: 2026-10-18T23:44:46.907837Z DEBUG niri::backend::tty: device changed: 57856
Oct 19 01:44:46 polaris niri[13472]: 2026-10-18T23:44:46.907863Z  WARN niri::backend::tty: unknown device; trying to add
Oct 19 01:44:46 polaris niri[13472]: 2026-10-18T23:44:46.907865Z DEBUG niri::backend::tty: adding device: 57856 "/dev/dri/card0"
Oct 19 01:44:46 polaris niri[13472]: 2026-10-18T23:44:46.907929Z  WARN niri::backend::tty: error adding device: Failed to open device: Invalid argument (os error 22)
Oct 19 01:44:46 polaris niri[13472]: 2026-10-18T23:44:46.907939Z DEBUG niri::backend::tty: pausing session
Oct 19 01:44:46 polaris niri[13472]: 2026-10-18T23:44:46.908055Z  WARN niri::backend::tty: error doing early import: Error::DeviceMissing
Oct 19 01:44:50 polaris niri[13472]: 2026-10-18T23:44:50.769928Z DEBUG niri::backend::tty: skipping UdevEvent::Changed as session is inactive
Oct 19 01:44:50 polaris niri[13472]: 2026-10-18T23:44:50.772222Z DEBUG niri::backend::tty: skipping UdevEvent::Changed as session is inactive
Oct 19 01:44:51 polaris niri[13472]: 2026-10-18T23:44:51.070473Z  WARN niri::handlers::layer_shell: no output for new layer surface, closing
Oct 19 01:44:51 polaris niri[13472]: 2026-10-18T23:44:51.070522Z  WARN niri::backend::tty: error doing early import: Error::DeviceMissing
Oct 19 01:44:51 polaris niri[13472]: 2026-10-18T23:44:51.070618Z  WARN niri::backend::tty: error doing early import: Error::DeviceMissing
Oct 19 01:44:55 polaris niri[13472]: 2026-10-18T23:44:55.193595Z  INFO niri::utils::signals::platform: quitting due to receiving signal SIGTERM
Oct 19 01:44:55 polaris niri[13472]: 2026-10-18T23:44:55.193660Z DEBUG niri::utils::watcher: exiting watcher thread for Regular { user_path: "/home/wffl/.config/niri/config.kdl", system_path: "/etc/niri/config.kdl" }
                                                    Os {
                                                        code: 32,
                                                        kind: BrokenPipe,
                                                        message: "Broken pipe",
                                                    },
                                                )
Oct 19 01:44:55 polaris systemd[13307]: niri.service: Consumed 27.706s CPU time over 41.402s wall clock time, 177.5M memory peak.
```

### Additional context

There is a number of (long solved) bugs/dicussions that seem related, but I couldn't successfully apply solutions from any of them.

- https://github.com/NixOS/nixpkgs/issues/436438
- https://discourse.nixos.org/t/niri-in-nixos-stable-25-05-black-screen/72420
- https://github.com/niri-wm/niri/issues/3007
- https://github.com/NixOS/nixpkgs/issues/430230

Since the issue seems to be related to graphics I'll also mention that this is happening on a "ROG Flow X13 GV302XI_GV302XI" laptop with "NVIDIA GeForce RTX 4070 Max-Q / Mobile [Discrete]" and "AMD Radeon 780M Graphics [Integrated]" GPUs.


### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.8, NixOS, 26.11 (Zokor), 26.11.20261001.c59305b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/fd5qgysvbfx27wj651swlr899w6jnbwd-source`


### Notify maintainers

@sodiboo @getchoo @zimward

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
GitHub: https://github.com/NixOS/nixpkgs/issues/575803
