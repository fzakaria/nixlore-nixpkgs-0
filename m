From: "bokicoder" <bokicoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/scx-loader: fix failure to run when `/etc` is immutable
Date: Sun, 14 Jun 2026 18:34:24 +0000
Message-ID: <531710.c4702668410@nixpkgs.nixlore.dev>
In-Reply-To: <531710@nixpkgs.nixlore.dev>
References: <531710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531710#issuecomment-4702668410
X-GitHub-Login: bokicoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this confirms the issue is due to `/etc` being immutable.
```
❯ PAGER=less systemctl status scx_loader
● scx_loader.service - DBUS on-demand loader of sched-ext schedulers
     Loaded: loaded (/etc/systemd/system/scx_loader.service; enabled; preset: ignored)
    Drop-In: /nix/store/lc7x1iw649215kga5cx5yzkx7cqkf5pw-system-units/scx_loader.service.d
             └─overrides.conf
     Active: active (running) since Mon 2026-06-15 02:22:32 CST; 1min 36s ago
 Invocation: c6e61560f5504884941c77b92333e7c6
   Main PID: 1361 (scx_loader)
         IP: 0B in, 0B out
         IO: 31.4M read, 0B written
      Tasks: 18 (limit: 18928)
     Memory: 87.5M (peak: 209.8M)
        CPU: 2.162s
     CGroup: /system.slice/scx_loader.service
             ├─1361 /nix/store/r6kzfydm6g7m3y752v8222cwvnxpkg2c-scx-loader-1.1.1/bin/scx_loader
             └─1617 scx_lavd --autopilot

6月 15 02:22:32 z3-air scx_loader[1617]:   overflow CPUs: [6, 1, 7, 2, 8, 3, 9, 4, 10, 5, 11]
6月 15 02:22:32 z3-air scx_loader[1617]: 2026-06-14T18:22:32.657701Z  INFO ThreadId(01) scx_lavd: scheds/rust/scx_lavd/src/main.rs:610: capacity bound:  12288 (100%)
6月 15 02:22:32 z3-air scx_loader[1617]:   primary CPUs:  [0]
6月 15 02:22:32 z3-air scx_loader[1617]:   overflow CPUs: [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11]
6月 15 02:22:32 z3-air scx_loader[1617]: 2026-06-14T18:22:32.701702Z  INFO ThreadId(01) scx_utils::libbpf_logger: rust/scx_utils/src/libbpf_logger.rs:11: libbpf: struct_ops lavd_ops: member sub_attach not f>
6月 15 02:22:32 z3-air scx_loader[1617]: 2026-06-14T18:22:32.701717Z  INFO ThreadId(01) scx_utils::libbpf_logger: rust/scx_utils/src/libbpf_logger.rs:11: libbpf: struct_ops lavd_ops: member sub_detach not f>
6月 15 02:22:32 z3-air scx_loader[1617]: 2026-06-14T18:22:32.701733Z  INFO ThreadId(01) scx_utils::libbpf_logger: rust/scx_utils/src/libbpf_logger.rs:11: libbpf: struct_ops lavd_ops: member sub_cgroup_id no>
6月 15 02:22:34 z3-air scx_loader[1617]: 2026-06-14T18:22:34.680121Z  WARN ThreadId(01) scx_utils::libbpf_logger: rust/scx_utils/src/libbpf_logger.rs:12: libbpf: map 'lavd_ops': BPF map skeleton link is uni>
6月 15 02:22:34 z3-air scx_loader[1617]: 2026-06-14T18:22:34.699844Z  INFO ThreadId(01) scx_lavd: scheds/rust/scx_lavd/src/main.rs:1095: scx_lavd scheduler is initialized (build ID: 1.1.1 x86_64-unknown-lin>
6月 15 02:22:34 z3-air scx_loader[1617]: 2026-06-14T18:22:34.699861Z  INFO ThreadId(01) scx_lavd: scheds/rust/scx_lavd/src/main.rs:1099: scx_lavd scheduler starts running.

~ took 2s 
❯ sudo rm -rf /etc/scx_loader.toml 
[sudo] Place your left index finger on the fingerprint reader

~ took 6s 
❯ sudo chattr +i /etc

~ 
❯ systemctl restart scx_loader
Job for scx_loader.service failed because the control process exited with error code.
See "systemctl status scx_loader.service" and "journalctl -xeu scx_loader.service" for details.

~ took 3s 
❯ PAGER=less systemctl status scx_loader
× scx_loader.service - DBUS on-demand loader of sched-ext schedulers
     Loaded: loaded (/etc/systemd/system/scx_loader.service; enabled; preset: ignored)
    Drop-In: /nix/store/lc7x1iw649215kga5cx5yzkx7cqkf5pw-system-units/scx_loader.service.d
             └─overrides.conf
     Active: failed (Result: exit-code) since Mon 2026-06-15 02:28:25 CST; 7s ago
   Duration: 5min 52.867s
 Invocation: e2125c4f6d054014b034bbae6bd2503c
    Process: 19270 ExecStart=/nix/store/r6kzfydm6g7m3y752v8222cwvnxpkg2c-scx-loader-1.1.1/bin/scx_loader (code=exited, status=226/NAMESPACE)
   Main PID: 19270 (code=exited, status=226/NAMESPACE)
         IP: 0B in, 0B out
         IO: 56K read, 0B written
   Mem peak: 2M
        CPU: 5ms

6月 15 02:28:25 z3-air systemd[1]: Starting DBUS on-demand loader of sched-ext schedulers...
6月 15 02:28:25 z3-air (scx_loader)[19270]: scx_loader.service: Failed to create destination mount point node '/run/systemd/mount-rootfs/etc/scx_loader.toml', ignoring: Operation not permitted
6月 15 02:28:25 z3-air (scx_loader)[19270]: scx_loader.service: Failed to mount /nix/store/ckblyy2iwcpscg3jd242ia1144yh7njk-scx_loader.toml to /run/systemd/mount-rootfs/etc/scx_loader.toml: No such file or >
6月 15 02:28:25 z3-air (scx_loader)[19270]: scx_loader.service: Failed to set up mount namespacing: /etc/scx_loader.toml: No such file or directory
6月 15 02:28:25 z3-air (scx_loader)[19270]: scx_loader.service: Failed at step NAMESPACE spawning /nix/store/r6kzfydm6g7m3y752v8222cwvnxpkg2c-scx-loader-1.1.1/bin/scx_loader: No such file or directory
6月 15 02:28:25 z3-air systemd[1]: scx_loader.service: Main process exited, code=exited, status=226/NAMESPACE
6月 15 02:28:25 z3-air systemd[1]: scx_loader.service: Failed with result 'exit-code'.
6月 15 02:28:25 z3-air systemd[1]: Failed to start DBUS on-demand loader of sched-ext schedulers.
```
