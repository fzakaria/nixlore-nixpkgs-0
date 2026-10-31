From: "Hy4ri" <Hy4ri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/hyprland: dropping cap_sys_nice wrapper in favor of rtkit causes SIGKILL (RLIMIT_RTTIME) during >200ms kernel DRM ioctls
Date: Sat, 31 Oct 2026 19:40:44 +0000
Message-ID: <581510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/581510
X-GitHub-Login: Hy4ri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Commit f61056b648325532ff79003dc161cf1f708909a0 (#580006) replaced `security.wrappers.Hyprland` (`cap_sys_nice+ep`) in `nixos/modules/programs/wayland/hyprland.nix` with `security.rtkit.enable = lib.mkDefault true;`.

When Hyprland acquires `SCHED_RR` via `rtkit` instead of `cap_sys_nice`, `tryRtkit()` in Hyprland (`src/init/initHelpers.cpp`) lowers `RLIMIT_RTTIME` to `rtkit-daemon`'s `RTTimeUSecMax` (`200,000 us` = 200 ms hard, `150,000 us` = 150 ms soft):
```
Max realtime timeout      150000               200000               us
```
Although Hyprland installs a `SIGXCPU` handler (`handleSigxcpu`) to demote the main thread back to `SCHED_OTHER` at the 150 ms soft limit, **a userspace `SIGXCPU` handler cannot run while the thread is executing inside a non-sleeping kernel syscall (`ioctl`)**:

1. On NixOS kernels (`CONFIG_POSIX_CPU_TIMERS_TASK_WORK=y`), `run_posix_cpu_timers()` defers `handle_posix_cpu_timers()` -> `check_thread_timers()` via `task_work_add(tsk, ..., TWA_RESUME)`, which only runs when the syscall returns to userspace (`exit_to_user_mode_loop`).
2. While the thread is inside a non-sleeping kernel call (such as an `nvidia-drm` / `nvidia-modeset` atomic commit or multi-GPU blit `ioctl` on hybrid Intel + NVIDIA laptops, which periodically takes >200 ms in ring 0), `p->rt.timeout` keeps incrementing on every scheduler tick (`task_tick_rt` -> `watchdog`).
3. When the `ioctl` finishes after >=200 ms and `check_thread_timers()` (`kernel/time/posix-cpu-timers.c:1030`) runs at syscall exit, `rttime >= hard` (`200,000 us`) is already true. Because `check_thread_timers()` checks the hard limit (`SIGKILL`) before the soft limit (`SIGXCPU`) and returns immediately, the kernel sends `SIGKILL` without ever delivering `SIGXCPU`.
4. `start-hyprland` sees Hyprland die without writing `"end"` to `--watchdog-fd` and respawns `Hyprland --watchdog-fd 4 --safe-mode`.

In addition, lowering the hard `RLIMIT_RTTIME` limit to 200 ms in Hyprland is irreversible without `CAP_SYS_RESOURCE` and is inherited by every child process spawned by Hyprland (`spawnRawProc()` does not reset `RLIMIT_RTTIME`, and `execve` resets `SIGXCPU` to `SIG_DFL`).

Restoring `security.wrappers.Hyprland` (`cap_sys_nice+ep`) fixes the crashes completely because `trySchedDirect()` succeeds without lowering `RLIMIT_RTTIME` from `unlimited`.

### Steps to reproduce

1. On a system with `programs.hyprland.enable = true;` on NixOS unstable (after f61056b648325532ff79003dc161cf1f708909a0) and hybrid Intel (`i915`, `eDP-1`) + NVIDIA (`nvidia-drm`, `HDMI-A-3`) outputs active, start Hyprland via `start-hyprland`.
2. Verify `/proc/$(pidof Hyprland)/limits` shows `Max realtime timeout 150000 200000 us` and `chrt -p $(pidof Hyprland)` shows `SCHED_RR|SCHED_RESET_ON_FORK`.
3. Within 5–25 minutes of normal use, an `nvidia-drm` / multi-GPU blit kernel `ioctl` exceeds 200 ms of CPU time, causing the kernel to send `SIGKILL` to Hyprland and `start-hyprland` to drop the session into `--safe-mode`.

This kernel behavior can also be reproduced standalone in C using Hyprland's exact `SIGXCPU` handler and `rtkit` setup:
```c
#define _GNU_SOURCE
#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <signal.h>
#include <sched.h>
#include <fcntl.h>
#include <sys/syscall.h>
#include <sys/resource.h>
#include <sys/mman.h>
#include <sys/uio.h>
#include <systemd/sd-bus.h>

static pid_t mainThreadTid;

void handleSigxcpu(int sig) {
    struct sched_param param = { .sched_priority = 0 };
    syscall(SYS_sched_setscheduler, mainThreadTid, SCHED_OTHER | SCHED_RESET_ON_FORK, &param);
    const char msg[] = "Realtime budget exceeded (SIGXCPU), dropping realtime scheduling\n";
    write(2, msg, sizeof(msg) - 1);
}

int main() {
    mainThreadTid = gettid();
    size_t sz = 1024UL * 1024 * 1024;
    char *buf = mmap(NULL, sz, PROT_READ | PROT_WRITE, MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
    for (size_t i = 0; i < sz; i += 4096) buf[i] = 1;
    int fd = open("/dev/zero", O_RDONLY);

    struct iovec iov[8];
    for (int i = 0; i < 8; i++) { iov[i].iov_base = buf; iov[i].iov_len = sz; }

    struct sigaction sa = { .sa_handler = handleSigxcpu, .sa_flags = SA_RESTART };
    sigaction(SIGXCPU, &sa, NULL);

    struct rlimit rl = { .rlim_cur = 150000, .rlim_max = 200000 };
    setrlimit(RLIMIT_RTTIME, &rl);

    sd_bus *bus = NULL;
    sd_bus_open_system(&bus);
    sd_bus_call_method(bus, "org.freedesktop.RealtimeKit1", "/org/freedesktop/RealtimeKit1",
        "org.freedesktop.RealtimeKit1", "MakeThreadRealtime", NULL, NULL, "tu",
        (uint64_t)mainThreadTid, (uint32_t)1);

    // Single kernel syscall taking >200ms in ring 0 -> killed with SIGKILL (exit 137),
    // handleSigxcpu is never called:
    readv(fd, iov, 8);
    return 0;
}
```
### Expected behaviour

Hyprland should not be killed with `SIGKILL` when a kernel DRM/GPU `ioctl` takes >200 ms (`security.wrappers.Hyprland` should either be retained or configurable in `programs.hyprland`).

### Screenshots

_No response_

### Relevant log output
```console
Oct 31 21:37:33 hyari rtkit-daemon[1551]: Successfully made thread 1487 of process 1487 owned by '1000' RT at priority 1.
Oct 31 21:46:17 hyari xdg-desktop-portal-gtk[2069]: Error reading events from display: Broken pipe
Oct 31 21:46:21 hyari rtkit-daemon[1551]: Successfully made thread 4628 of process 4628 owned by '1000' RT at priority 1.
```
### Additional context

Workaround in user config:
```nix
security.wrappers.Hyprland = {
  owner = "root";
  group = "root";
  capabilities = "cap_sys_nice+ep";
  source = lib.getExe config.programs.hyprland.package;
};
```
### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.0, NixOS, 26.11 (Zokor), 26.11.20261030.1c89083`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - nixpkgs: `/nix/store/cm5m4hjjh37s6z82rwa0vhkbcga3m8bq-source`

### Notify maintainers

@andresilva @fufexan

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/581510
