From: "djkey" <djkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/nvidia, nvidia-x11: fix suspend-then-hibernate and hybrid-sleep when kernelSuspendNotifier is disabled
Date: Tue, 24 Nov 2026 10:13:11 +0000
Message-ID: <592513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592513
X-GitHub-Login: djkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

This PR fixes NVIDIA power management support for `suspend-then-hibernate` and `hybrid-sleep` when using NVIDIA proprietary drivers (`powerManagement.enable = true` with `kernelSuspendNotifier = false`).

### Background
While carrying my laptop in a backpack with the lid closed, I noticed that it was getting very hot and never actually turned off.

After searching online, I switched sleep to deep S3. That worked, but led to another issue: over the weekend the battery drained completely. I didn't want to use full hibernation on every lid close either. Then I found out about `suspend-then-hibernate` (letting Linux stay in suspend and transition to hibernation after long inactivity).

That's when the real trouble started: the laptop refused to sleep at all. Fans would spin up aggressively and drain the battery even faster.

Looking at `journalctl` right around the sleep attempt:

```text
лис 15 09:05:28 nixos systemd[1]: Starting NVIDIA system suspend actions...
лис 15 09:05:28 nixos systemd[1]: Starting Sleep Actions...
...
лис 15 09:05:28 nixos systemd[1]: Finished Sleep Actions.
лис 15 09:05:28 nixos systemd[1]: Reached target Sleep.
лис 15 09:05:28 nixos niri[2197]: 2026-11-15T07:05:28.777398Z  WARN niri::backend::tty: error queueing frame: The underlying drm surface encountered an error: DRM access error: Page flip commit failed on device /dev/dri/card1
лис 15 09:05:28 nixos systemd[1]: nvidia-suspend.service: Deactivated successfully.
лис 15 09:05:28 nixos systemd[1]: Finished NVIDIA system suspend actions.
лис 15 09:05:28 nixos systemd[1]: Starting System Suspend then Hibernate...
...
лис 15 09:05:29 nixos systemd-sleep[478469]: Performing sleep operation 'suspend'...
лис 15 09:05:29 nixos kernel: PM: suspend entry (deep)
...
лис 15 09:05:36 nixos systemd-sleep[478469]: System returned from sleep operation 'suspend-then-hibernate'.
лис 15 09:05:37 nixos systemd-logind[1051]: Operation 'suspend-then-hibernate' finished.
```

And then this exact cycle repeated every ~30 seconds as long as the lid stayed closed:
```text
лис 15 09:06:05 nixos systemd-sleep[480007]: Performing sleep operation 'suspend'...
лис 15 09:06:12 nixos systemd-sleep[480007]: System returned from sleep operation 'suspend-then-hibernate'.
...
лис 15 09:06:41 nixos systemd-sleep[481539]: Performing sleep operation 'suspend'...
лис 15 09:06:49 nixos systemd-sleep[481539]: System returned from sleep operation 'suspend-then-hibernate'.
```

Since the laptop is configured to run on the integrated Intel GPU for power saving, I was surprised to see NVIDIA going through the sleep procedure at all. Even more suspicious was how it finished instantaneously — unlike other services where you typically see events interleaved during the sleep sequence, `nvidia-suspend.service` completed in a fraction of a second before `System Suspend then Hibernate` even properly started.


I decided to inspect `nvidia-suspend.service` with `systemctl show nvidia-suspend.service` and noticed:
```text
RequiredBy=systemd-suspend.service
Before=systemd-suspend.service
```
There was no mention of `systemd-suspend-then-hibernate.service` at all.

Looking further down at the entry point:
```text
ExecStart=/nix/store/...-nvidia-x11-580.178.04/bin/nvidia-sleep.sh suspend
```
Checking `nvidia-sleep.sh`, the script itself explicitly supports `is-suspend-then-hibernate-supported`, so the problem wasn't in the script itself.

Then I wanted to check where the system declares these sleep services:
```bash
grep -rn "nvidia-suspend" /mnt/storage/nixpkgs/nixos/modules/
```
```text
/mnt/storage/nixpkgs/nixos/modules/hardware/video/nvidia.nix:833:                nvidia-suspend = (nvidiaService "suspend") // {
```
Looking at the definition, there were only two modes declared — suspend and hibernate — but no `suspend-then-hibernate` (nor `hybrid-sleep`).

Searching for examples of how `systemd-suspend-then-hibernate.service` is handled in other NixOS modules, I found `services/security/physlock.nix`, where it was explicitly added to the sleep targets list. Following that pattern, I added `systemd-suspend-then-hibernate.service` (and while at it, `systemd-hybrid-sleep.service` as well) to `suspendUnits` and `resumeUnits`.

Additionally, I noticed that `nvidiaService` in `nvidia.nix` only provided `path = [ pkgs.kbd ]`. Looking inside `nvidia-sleep.sh`, `kbd` alone (`chvt`, `fgconsole`) is clearly not enough: the script actively uses commands like `mkdir`, `cat`, and `rm`. I found that they belong to `pkgs.coreutils` and added it to `path` in `nvidia.nix`. While at it, I checked the intermediate sleep hook (`system-sleep/nvidia`) and realized it calls the same script directly without any service wrapper, so it was also missing `coreutils` (and `kbd`). To fix that cleanly, I injected both into `nvidia-sleep.sh`'s `PATH` in `builder.sh`.

After applying these fixes, the laptop finally started to suspend properly. However, an issue remained during the transition to hibernation: upon waking up after long sleep, the screen stayed black and the system would hang. Searching for this problem brought me to ArchWiki's NVIDIA power management documentation, which mentioned that for intermediate transitions during `suspend-then-hibernate`, systemd relies on scripts in `/etc/systemd/system-sleep/`. Checking this folder on my system, it turned out to be completely empty. The driver package already had the official hook built (`${nvidia_x11.out}/lib/systemd/system-sleep/nvidia`), but it was never linked into `/etc/systemd/system-sleep/`. Linking it via `environment.etc` resolved the freeze.


After all these fixes, the laptop finally started sleeping properly and smoothly transitioning to hibernation.

## Testing
Tested and verified on my laptop ASUS X512UF(Intel Core i5-8250U, NVIDIA GeForce MX130, 8GB RAM, Linux 6.12 LTS). Over a week of daily use, there were no regressions or sleep failures with this configuration. (While testing this, I encountered a few other related bugs in adjacent parts of the system, and I will submit fixes for them in the order I ran into them).

- [x] Tested on hardware
- [x] Formatted with `treefmt`
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md), and [nixos/README.md](https://github.com/NixOS/nixpkgs/blob/master/nixos/README.md)

Supersedes #440422
Closes #371058

---
GitHub: https://github.com/NixOS/nixpkgs/pull/592513
base-commit: c3a77018770feef1e6b4359420b9371db8bb5066
