From: "clement-songis" <clement-songis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/lvm: systemd initrd interrupts LVM autoactivation of a thin pool at switch-root, and stage 2 never retries it
Date: Tue, 01 Dec 2026 17:07:22 +0000
Message-ID: <596182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/596182
X-GitHub-Login: clement-songis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

With a systemd initrd, LVM event autoactivation of the root VG starts in the initrd and can still be running when the initrd switches root. systemd then stops the transient `lvm-activate-<vg>` unit, killing `thin_check` on a thin pool of that VG. The thin pool and its thin LVs stay inactive, and `/run/lvm/vgs_online/<vg>` (created by `pvscan --vgonline`) survives the switch, so the stage-2 udev coldplug reports the VG as already handled and activates nothing. Any non-`nofail` mount of a thin LV then times out and the boot ends in emergency mode, without network.

It is a race: the same host booted fine the day before, when activation finished 0.6 s before switch-root.

### Setup

- Root LV `vg0/root` and swap in VG `vg0`; the same VG holds a thin pool `vg0/pool` with thin LVs mounted from `fileSystems` (by label, ext4, no `nofail`).
- `boot.initrd.systemd.enable = true` (hence `boot.initrd.services.lvm.enable` by default), `services.lvm.boot.thin.enable = true`.

### Journal of the failed boot
```
15:16:53.963 lvm[165]: PV /dev/nvme0n1p3 online, VG vg0 is complete.
15:16:54.000 systemd[1]: Started [systemd-run] .../lvm vgchange -aay --autoactivation event vg0.
15:16:54.051 systemd[1]: Found device /dev/mapper/vg0-root.
15:16:54.201 systemd[1]: Mounted /sysroot.
15:16:54.990 systemd[1]: Reached target Initrd Default Target.
15:16:55.008 systemd[1]: Stopped target Initrd Default Target.
15:16:55.011 lvm[167]:   wait4 child process 185 failed: Interrupted system call
15:16:55.011 lvm[167]:   Check of pool vg0/pool failed (status:-1). Manual repair required!
15:16:55.024 systemd[1]: lvm-activate-vg0.service: Main process exited, code=exited, status=5/NOTINSTALLED
15:16:58.412 systemd[1]: Expecting device /dev/disk/by-label/data...
15:18:28.755 systemd[1]: Timed out waiting for device /dev/disk/by-label/data.
15:18:28.764 systemd[1]: Started Emergency Shell.
```
The pool was not damaged: from the emergency shell, `dmsetup remove vg0-pool_tmeta vg0-pool_tdata` (left half activated by the interrupted run) then `vgchange -ay vg0` ran `thin_check` to completion and activated every LV.

On the previous, successful boot the stage-2 coldplug only logged `lvm[491]: VG vg0 finished`, which confirms that stage 2 relies entirely on the initrd's activation.

### Expected behaviour

Either the initrd does not switch root while an `lvm-activate-*` unit it started is still running, or stage 2 activates whatever the initrd did not finish.

### Possible directions

- Order the transient activation before `initrd-switch-root.target` in the initrd (it is started with `DefaultDependencies=no`, so nothing waits for it).
- Remove `/run/lvm/vgs_online` (and `pvs_online`) when leaving the initrd, so the stage-2 udev coldplug autoactivates again; activation is idempotent.
- Do as dracut's `70lvm` module: its initrd does not install lvm2's `69-dm-lvm.rules`. Its own `64-lvm.rules` queues `lvm_scan` in the initqueue, which activates the LVs given by `rd.lvm.lv=` (generated for the host's boot filesystems in host-only mode; every VG when none is given) with plain `lvchange`/`vgchange -ay`. That finishes before switch-root and writes no `vgs_online` file, so lvm2's own rules autoactivate the rest in stage 2.

### Workaround

`nofail` on the thin LV mounts keeps the host bootable; a stage-2 oneshot running `vgchange -aay --autoactivation event <vg>` before those mounts activates what the initrd left behind.

### Metadata

- NixOS 26.05.20261129.9aa1957 (Yarara), x86_64-linux
- kernel 7.3.6 (`linuxPackages_latest`)
- systemd 260.5, lvm2 2.03.39, thin-provisioning-tools 1.3.2

Related but different: #50346 (scripted stage 1 activating every VG), #15516 (`thin_check`/`cache_check` paths).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/596182
