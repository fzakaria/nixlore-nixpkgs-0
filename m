From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-rebuild-ng: nixos-rebuild switch is killed when switching desktops
Date: Sun, 15 Nov 2026 19:19:40 +0000
Message-ID: <588708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/588708
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

I switched between a configuration with GNOME and COSMIC desktops and back. Both times, the terminal running nixos-rebuild was killed, leaving me with a half build system.

**Fix**: Login to tty2 and run rebuilld again. Then reboot.

### Steps to reproduce

1. nixos-rebuild switch

### Expected behaviour

nixos-rebuild switch should finish when i start it. it should not kill itself

from a users perspective, i would expect to see the login screen of my new desktop, since the task a gave the computer was to change the desktops. so nixos-rebuild switch would have to keep running in the background and makes sure the old desktop is stopped and the new started properly

### Screenshots

_No response_

### Relevant log output

```console
Nov 15 19:50:54 workstation systemd-coredump[39350]: Process 2756 (.xdg-desktop-po) of user 1000 dumped core.
...
Nov 15 19:50:54 workstation kernel: NVRM: VM: invalid mmap context
Nov 15 19:50:55 workstation systemd[1557]: app-cosmic-com.system76.CosmicAppList-2905.scope: Consumed 1h 7min 10.976s CPU time over 4h 38min 10.305s wall clock time, 8.6G memory peak.

...

Nov 15 19:52:23 workstation nixos[39986]: finished switching to system configuration /nix/store/q96l3fvhpx2vdlxcn51scf6k6rj6aqf3-nixos-system-workstation-26.05.14234.f1e5c356f35d
Nov 15 19:52:23 workstation systemd[1]: nixos-rebuild-switch-to-configuration.service: Deactivated successfully.
Nov 15 19:52:23 workstation systemd[1]: nixos-rebuild-switch-to-configuration.service: Consumed 299ms CPU time over 5.329s wall clock time, 19.3M memory peak, 2.9M read from disk, 87.5K written to disk.
Nov 15 19:52:24 workstation kernel: NVRM: API mismatch: the client '.gnome-shell-wr' (pid 41091)
                                    NVRM: has the version 595.71.05, but this kernel module has
                                    NVRM: the version 595.112.07.  Please make sure that this
                                    NVRM: kernel module and all NVIDIA driver components
                                    NVRM: have the same version.
Nov 15 19:52:24 workstation gnome-shell[41091]: libEGL warning: pci id for fd 15: 10de:2786, driver (null)
Nov 15 19:52:24 workstation gnome-shell[41091]: pci id for fd 16: 10de:2786, driver (null)
Nov 15 19:52:24 workstation gnome-shell[41091]: pci id for fd 17: 10de:2786, driver (null)
Nov 15 19:52:24 workstation gnome-shell[41091]: libEGL warning: egl: failed to create dri2 screen
Nov 15 19:52:24 workstation gnome-shell[41091]: libEGL warning: pci id for fd 15: 10de:2786, driver (null)
Nov 15 19:52:24 workstation gnome-shell[41091]: pci id for fd 16: 10de:2786, driver (null)
Nov 15 19:52:24 workstation gnome-shell[41091]: pci id for fd 17: 10de:2786, driver (null)
Nov 15 19:52:24 workstation gnome-shell[41091]: libEGL warning: egl: failed to create dri2 screen
Nov 15 19:52:24 workstation gnome-shell[41091]: libEGL warning: pci id for fd 15: 10de:2786, driver (null)
Nov 15 19:52:24 workstation rtkit-daemon[40348]: Successfully made thread 41118 of process 41091 owned by '60578' high priority at nice level -15.
Nov 15 19:52:24 workstation gnome-shell[41091]: Thread 'KMS thread' will be using high priority scheduling
Nov 15 19:52:24 workstation gnome-shell[41091]: Device '/dev/dri/card1' prefers shadow buffer
Nov 15 19:52:24 workstation gnome-shell[41091]: Added device '/dev/dri/card1' (nvidia-drm) using atomic mode setting.
Nov 15 19:52:24 workstation gnome-shell[41091]: Failed to initialize accelerated iGPU/dGPU framebuffer sharing: No EGL display
Nov 15 19:52:24 workstation gnome-shell[41091]: Created gbm renderer for '/dev/dri/card1'
Nov 15 19:52:24 workstation gnome-shell[41091]: Boot VGA GPU /dev/dri/card1 selected as primary
Nov 15 19:52:24 workstation gnome-shell[41091]: Failed to setup: The GPU /dev/dri/card1 chosen as primary is not supported by EGL.
Nov 15 19:52:25 workstation systemd[41025]: org.gnome.Shell@gdm.service: Failed with result 'protocol'.
Nov 15 19:52:25 workstation systemd[41025]: Failed to start GNOME Shell.
Nov 15 19:52:25 workstation systemd[41025]: Dependency failed for GNOME Session (session: gnome-login).
Nov 15 19:52:25 workstation systemd[41025]: gnome-session@gnome-login.target: Job gnome-session@gnome-login.target/start failed with result 'dependency'.
Nov 15 19:52:25 workstation systemd[41025]: gnome-session@gnome-login.target: Triggering OnFailure= dependencies.
Nov 15 19:52:25 workstation systemd[41025]: org.gnome.Shell@gdm.service: Consumed 424ms CPU time over 1.731s wall clock time, 290.1M memory peak.
```

Full log: [switch-desktops.zip](https://github.com/user-attachments/files/34884496/switch-desktops.zip)

### Additional context

Config 1:

```
  # Enable the GNOME Desktop Environment.
  services.displayManager.gdm.enable = true;
  services.desktopManager.gnome.enable = true;
  services.gnome.games.enable = true;
```

Config 2:
```
  # Enable the COSMIC desktop environment
  services.desktopManager.cosmic.enable = true;

  # Enable the COSMIC login manager
  services.displayManager.cosmic-greeter.enable = true;
```

Also happens when going from GNOME to Budgie on NixOS stable.

Also happens with some desktops when updating them: https://github.com/NixOS/nixpkgs/issues/556736

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.63, NixOS, 26.05 (Yarara), 26.05.14234.f1e5c356f35d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - channels(root): `"nixos-26.05"`
 - nixpkgs: `/nix/store/mxf1h9nsb4p0cxfq0jyfhnnpigh5wgcs-nixos-26.05/nixos`

My configuration change was from stable to unstable and back. But i think this affects every version.

### Notify maintainers

@thiagokokada

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/588708
