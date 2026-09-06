From: "TimSeyschab" <TimSeyschab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Linux 6.18.49: reproducible kernel BUG at fs/namei.c:844 (try_to_unlazy) under Nix load on bare-metal NixOS
Date: Sun, 06 Sep 2026 13:39:51 +0000
Message-ID: <560549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/560549
X-GitHub-Login: TimSeyschab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

On bare-metal NixOS, Linux 6.18.49 reproducibly hits:
```text
kernel BUG at fs/namei.c:844!
RIP: 0010:try_to_unlazy+0xb1/0xd0
Voluntary context switch within RCU read-side critical section!
rcu: INFO: rcu_preempt detected stalls on CPUs/tasks
```
The task triggering the oops is consistently `nix` while evaluating/building the local flake. Pinning the host back to `pkgs.linuxPackages_6_12` (`6.12.108`) avoids the crash under the same repro workload.

This is similar in signature to https://github.com/microsoft/WSL/issues/41191, but this report is not WSL/9P: it is bare-metal NixOS on btrfs.

## Environment

- NixOS: `26.05.20260905.6713828`
- nixpkgs revision: `6713828a351efa628b025a1adf7f43cbf8597513`
- Failing kernel: `6.18.49 #1-NixOS SMP PREEMPT_DYNAMIC Wed Sep 2 12:31:51 UTC 2026`
- Working kernel after mitigation: `6.12.108 #1-NixOS SMP PREEMPT_DYNAMIC Wed Sep 2 12:31:02 UTC 2026`
- CPU: Intel Core i9-14900KF, 32 logical CPUs, microcode `0x137`
- Board/BIOS from kernel log: Gigabyte Z790 AORUS ELITE AX-W, BIOS F12 06/12/2026
- Root filesystem: btrfs on NVMe, subvol `/@`, options include `rw,relatime,ssd,discard=async,space_cache=v2`
- Relevant PCI devices:
  - Intel AX211 Wi-Fi: `8086:7a70`, subsystem `8086:0094`, driver `iwlwifi`
  - NVIDIA GPU: `10de:2684` with out-of-tree NVIDIA modules loaded
  - Realtek Ethernet: `10ec:8125`

The crash logs are tainted due to NVIDIA out-of-tree modules (`Tainted: G O`, then `D` after oops), but the oops consistently happens in VFS path lookup while `nix` is doing filesystem-heavy work.

## Timeline

Boot history from journald:
```text
Sep 06 13:41:58: Linux 7.1.13, later iwlwifi Microcode SW error + RCU stalls
Sep 06 14:58:24: Linux 7.1.13, iwlwifi "Unhandled alg: 0x707"
Sep 06 15:06:54: Linux 6.18.49, first observed fs/namei.c:844 try_to_unlazy BUG at 15:11:28
Sep 06 15:15:10: Linux 6.18.49, repeated fs/namei.c:844 try_to_unlazy BUG at 15:16:29
Sep 06 15:20:50: Linux 6.18.49, repeated fs/namei.c:844 try_to_unlazy BUG at 15:22:51
Sep 06 15:24:24: Linux 6.18.49, repeated fs/namei.c:844 try_to_unlazy BUG at 15:26:00
Sep 06 15:28:54: Linux 6.12.108, same repro workload completed without matching kernel errors
```
## Reproduction

The issue was reproduced multiple times by running filesystem-heavy Nix work while also forcing repeated Wi-Fi scans. The Wi-Fi part may be incidental; after iwlwifi power saving/11ax was disabled, the `fs/namei.c` BUG still reproduced on 6.18.49.
```bash
start="$(date "+%Y-%m-%d %H:%M:%S")"
timeout 120 bash -c 'for i in $(seq 1 40); do nmcli dev wifi list --rescan yes >/dev/null 2>&1 || true; sleep 3; done' &
timeout 120 bash -c 'for i in $(seq 1 12); do sudo nix build /etc/nixos#checks.x86_64-linux.valdore --no-link >/dev/null || exit 1; sudo nix flake check /etc/nixos --no-build >/dev/null || exit 1; done' &
wait
journalctl -b 0 -k --since "$start" --no-pager | grep -Ei 'kernel BUG|try_to_unlazy|fs/namei|rcu: INFO|blocked for more than|task:nix|iwlwifi|panic|lockup|watchdog|BUG:|WARNING:'
```
On 6.18.49, the host repeatedly became unresponsive enough to require reboot. On 6.12.108, the same test ran for 120 seconds; the Nix loop exited `0`, the Wi-Fi loop exited only due to `timeout` (`124`), and no matching kernel errors were logged.

## Representative Kernel Trace
```text
Sep 06 15:22:51 valdore kernel: kernel BUG at fs/namei.c:844!
Sep 06 15:22:51 valdore kernel: Oops: invalid opcode: 0000 [#1] SMP NOPTI
Sep 06 15:22:51 valdore kernel: CPU: 8 UID: 0 PID: 2471 Comm: nix Tainted: G           O        6.18.49 #1-NixOS PREEMPT(lazy)
Sep 06 15:22:51 valdore kernel: Hardware name: Gigabyte Technology Co., Ltd. Z790 AORUS ELITE AX-W/Z790 AORUS ELITE AX-W, BIOS F12 06/12/2026
Sep 06 15:22:51 valdore kernel: RIP: 0010:try_to_unlazy+0xb1/0xd0
Sep 06 15:22:51 valdore kernel: Call Trace:
Sep 06 15:22:51 valdore kernel:  <TASK>
Sep 06 15:22:51 valdore kernel:  complete_walk+0x35/0xb0
Sep 06 15:22:51 valdore kernel:  path_lookupat+0xea/0x180
Sep 06 15:22:51 valdore kernel:  filename_lookup+0xf7/0x200
Sep 06 15:22:51 valdore kernel:  vfs_statx+0x7a/0x160
Sep 06 15:22:51 valdore kernel:  vfs_fstatat+0x6b/0xa0
Sep 06 15:22:51 valdore kernel:  __do_sys_newfstatat+0x3b/0x80
Sep 06 15:22:51 valdore kernel:  do_syscall_64+0xd6/0x7c0
Sep 06 15:22:51 valdore kernel:  entry_SYSCALL_64_after_hwframe+0x77/0x7f
Sep 06 15:22:51 valdore kernel:  </TASK>
Sep 06 15:22:51 valdore kernel: Voluntary context switch within RCU read-side critical section!
Sep 06 15:22:51 valdore kernel: WARNING: CPU: 24 PID: 2471 at kernel/rcu/tree_plugin.h:332 rcu_note_context_switch+0x64e/0x6d0
Sep 06 15:23:12 valdore kernel: rcu: INFO: rcu_preempt detected stalls on CPUs/tasks:
Sep 06 15:23:12 valdore kernel: task:nix state:D pid:2471
```
Another reproduction hit the same BUG via `path_openat`/`openat` rather than `statx`:
```text
Sep 06 15:11:28 valdore kernel: kernel BUG at fs/namei.c:844!
Sep 06 15:11:28 valdore kernel: CPU: 8 UID: 0 PID: 2595 Comm: nix Tainted: G           O        6.18.49 #1-NixOS PREEMPT(lazy)
Sep 06 15:11:28 valdore kernel: RIP: 0010:try_to_unlazy+0xb1/0xd0
Sep 06 15:11:28 valdore kernel: Call Trace:
Sep 06 15:11:28 valdore kernel:  complete_walk+0x35/0xb0
Sep 06 15:11:28 valdore kernel:  path_openat+0x36e/0x12e0
Sep 06 15:11:28 valdore kernel:  do_filp_open+0xd8/0x180
Sep 06 15:11:28 valdore kernel:  do_sys_openat2+0x88/0xe0
Sep 06 15:11:28 valdore kernel:  __x64_sys_openat+0x61/0xa0
```
## Current Workaround

The system is now pinned to `pkgs.linuxPackages_6_12` and no longer reproduces the crash under the same workload:
```nix
boot.kernelPackages = pkgs.linuxPackages_6_12;
```
Additional Wi-Fi stability settings were kept because the first failure mode observed on newer kernels involved Intel AX211 firmware resets:
```nix
boot.extraModprobeConfig = ''
  options iwlwifi power_save=0 uapsd_disable=3 disable_11ax=1
  options iwlmvm power_scheme=1
'';

networking.networkmanager.wifi.scanRandMacAddress = false;
```
## Notes

The minimal actionable result so far is:

- Linux 6.18.49 on this NixOS host: reproducible `try_to_unlazy` BUG under Nix path lookup workload.
- Linux 6.12.108 on the same host/config: same workload passes.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/560549
