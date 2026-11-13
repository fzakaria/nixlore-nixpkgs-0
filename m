From: "craigfurman" <craigfurman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mutter: core dumps at startup since version 51.0 (potential nvidia driver interaction)
Date: Fri, 13 Nov 2026 15:42:48 +0000
Message-ID: <587731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/587731
X-GitHub-Login: craigfurman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Since updating my system nixpkgs revision to one that includes gnome-shell 51.0 (from one that was on 50.4), the system boots to a black screen after reaching the graphical user interface systemd target. To use the GNOME shell I had to roll choose an older boot configuration.

I see this in the syslog:
```
Nov 12 17:59:47 chargin-chuck dbus-broker-launch[1992]: Ready
Nov 12 17:59:47 chargin-chuck kernel: .gnome-shell-wr[1957]: segfault at 8 ip 0000749662dc552a sp 00007ffedefb3aa0 error 4 in libmutter-51.so.0.0.0[1c552a,749662c71000+1e0000] likely on CPU 4 (core 4, socket 0)
Nov 12 17:59:47 chargin-chuck kernel: Code: 89 f7 e8 71 7c eb ff e9 0b fd ff ff 0f 1f 40 00 48 8b 45 c0 4c 8d 2d 08 c7 08 00 be 10 00 00 00 48 8d 15 a9 42 0b 00 4c 89 ef <48> 8b 48 08 31 c0 e8 9b e0 ea ff e9 07 fd ff ff 66 0f 1f 44 00 00
Nov 12 17:59:47 chargin-chuck systemd-coredump[1994]: Process 1957 (.gnome-shell-wr) of user 60578 terminated abnormally with signal 11/SEGV, processing...
Nov 12 17:59:47 chargin-chuck systemd[1]: Started Process Core Dump (PID 1994/UID 0).
```
Here is the core dump log: [gnome-core-dump.log](https://github.com/user-attachments/files/34811270/gnome-core-dump.log), with the stacktrace appearing to originate from mutter

### Steps to reproduce

I admittedly haven't got a lot to go on, but this crash looks somewhat similar to an upstream bug report in mutter relating to legacy nvidia drivers:

- <https://gitlab.gnome.org/GNOME/mutter/-/work_items/5074>
- <https://gitlab.gnome.org/GNOME/mutter/-/merge_requests/5355>
- <https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=1151665>

I'm aware this is a very weak link, and to be honest the main reason I'm even mentioning nvidia is that if this was a widespread gnome/mutter crash, I'd expect to see another bug open already. This piece of aging hardware is the main "niche" thing about my system.

My nvidia-related nixos settings are:
```
{ config, ... }:
{
  hardware = {
    graphics.enable = true;

    nvidia = {
      # Modesetting is required.
      modesetting.enable = true;

      # Nvidia power management. Experimental, and can cause sleep/suspend to fail.
      # Enable this if you have graphical corruption issues or application crashes after waking
      # up from sleep. This fixes it by saving the entire VRAM memory to /tmp/ instead
      # of just the bare essentials.
      powerManagement.enable = false;

      # Fine-grained power management. Turns off GPU when not in use.
      # Experimental and only works on modern Nvidia GPUs (Turing or newer).
      powerManagement.finegrained = false;

      # Use the NVidia open source kernel module (not to be confused with the
      # independent third-party "nouveau" open source driver).
      # Support is limited to the Turing and later architectures. Full list of
      # supported GPUs is at:
      # https://github.com/NVIDIA/open-gpu-kernel-modules#compatible-gpus
      # Only available from driver 515.43.04+
      open = false;

      # Enable the Nvidia settings menu,
      # accessible via `nvidia-settings`.
      nvidiaSettings = true;

      # Optionally, you may need to select the appropriate driver version for your specific GPU.
      package = config.boot.kernelPackages.nvidiaPackages.legacy_580;
    };
  };

  services.xserver.videoDrivers = [ "nvidia" ];
}
```
I believe these are the recommended settings for my rather outdated GPU, an Nvidia GTX 1070, hence the legacy driver.

So, as far as I can tell, reproduction steps are to use a recent revision of nixpkgs that includes gnome 51.0 (including that corresponding version of mutter), on a desktop system with an nvidia GPU that requires legacy branch drivers (https://wiki.nixos.org/wiki/NVIDIA#Legacy_branches).

But nvidia may be a red herring! Apologies if so, and I know this isn't the most scientific bug report.

### Minimal reproducer
```nix

```
### Expected behaviour

The system displays GNOME's UI after booting.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.63, NixOS, 26.11 (Zokor), 26.11.20261111.d4f25a3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - channels(root): `""`
 - nixpkgs: `/nix/store/yxkqzvl5bf7knrh55lbl5xjxksq6ydmp-source`

### Notify maintainers

@bobby285271 @jtojnar @nekowinston @theCapypara @thunze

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
GitHub: https://github.com/NixOS/nixpkgs/issues/587731
