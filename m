From: "kalishxern" <kalishxern@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: scx_full: scx_lavd and scx_bpfland fail to load BPF program on Linux 7.0.10
Date: Mon, 25 May 2026 07:13:35 +0000
Message-ID: <523534.c4532313503@nixpkgs.nixlore.dev>
In-Reply-To: <523534@nixpkgs.nixlore.dev>
References: <523534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/523534#issuecomment-4532313503
X-GitHub-Login: kalishxern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tested `scx_lavd` and `scx_bpfland`, they both work on the current `nixos-unstable` ([2991645](https://github.com/NixOS/nixpkgs/commit/29916453413845e54a65b8a1cf996842300cd299)) with linux `7.0.9`. Can you confirm the same so we can know if it's a regression with `7.0.10`?
> 
> Also, please ping the relevant maintainers when opening an issue.
> 
> CC [@JohnRTitor](https://github.com/JohnRTitor)

"Also, please ping the relevant maintainers when opening an issue." Okay apologize I'm new, searching 'scx.full' https://search.nixos.org/packages there is no below so I just not mention.

Here my bloated logs:

```
[yuda@nixos:~]$ sudo systemctl status scx.service
× scx.service - SCX scheduler daemon
     Loaded: loaded (/etc/systemd/system/scx.service; enabled; preset: ignored)
     Active: failed (Result: start-limit-hit) since Sun 2026-05-24 16:18:06 WIB; 21h ago
   Duration: 236ms
 Invocation: 77006fb6193543e9b6f7f37db7c88f82
    Process: 26013 ExecStart=/nix/store/gik3rh1vz2jlgnifb9dh6vc6sxwwz9jj-bash-5.3p9/bin/bash -c exec /nix/store/43i8ca271fwr78vd0xg2cls4fsn08gda-scx_full-1.1.1/bin/${SCX_SCHEDULER_OVERRIDE:-$SCX_SCHEDULER} ${SCX_FLAGS_OVERRIDE:-$SCX_FLAGS} (code=exited, status=1/FAI>
   Main PID: 26013 (code=exited, status=1/FAILURE)
         IP: 0B in, 0B out
         IO: 0B read, 0B written
   Mem peak: 25M
        CPU: 201ms

May 24 16:18:06 nixos systemd[1]: scx.service: Scheduled restart job, restart counter is at 2.
May 24 16:18:06 nixos systemd[1]: scx.service: Start request repeated too quickly.
May 24 16:18:06 nixos systemd[1]: scx.service: Failed with result 'start-limit-hit'.
May 24 16:18:06 nixos systemd[1]: Failed to start SCX scheduler daemon.


[yuda@nixos:~]$ sudo journalctl -u scx.service -b 0 
May 24 12:51:46 nixos systemd[1]: Started SCX scheduler daemon.
May 24 12:51:46 nixos bash[1105]: 2026-05-24T05:51:46.692957Z  INFO ThreadId(01) scx_lavd: scheds/rust/scx_lavd/src/main.rs:353: Performance mode is enabled.
May 24 12:51:46 nixos bash[1105]: 2026-05-24T05:51:46.693155Z  INFO ThreadId(01) scx_lavd: scheds/rust/scx_lavd/src/main.rs:377: Energy model won't be used for CPU preference order.
May 24 12:51:46 nixos bash[1105]: 2026-05-24T05:51:46.693163Z  INFO ThreadId(01) scx_lavd: scheds/rust/scx_lavd/src/main.rs:390: Pinned task slice mode is enabled (5000 us). Pinned tasks will use per-CPU DSQs.
May 24 12:51:46 nixos bash[1105]: 2026-05-24T05:51:46.693169Z  INFO ThreadId(01) scx_lavd: scheds/rust/scx_lavd/src/main.rs:1062: Opts {
May 24 12:51:46 nixos bash[1105]:     verbose: 0,
May 24 12:51:46 nixos bash[1105]:     autopilot: false,
May 24 12:51:46 nixos bash[1105]:     autopower: false,
May 24 12:51:46 nixos bash[1105]:     performance: true,
May 24 12:51:46 nixos bash[1105]:     powersave: false,
May 24 12:51:46 nixos bash[1105]:     balanced: false,
May 24 12:51:46 nixos bash[1105]:     slice_max_us: 5000,
May 24 12:51:46 nixos bash[1105]:     slice_min_us: 500,
May 24 12:51:46 nixos bash[1105]:     lat_load_target_pct: 100,
May 24 12:51:46 nixos bash[1105]:     mig_delta_pct: 0,
May 24 12:51:46 nixos bash[1105]:     lb_low_util_pct: 25,
May 24 12:51:46 nixos bash[1105]:     lb_local_dsq_util_pct: 10,
May 24 12:51:46 nixos bash[1105]:     pinned_slice_us: Some(
May 24 12:51:46 nixos bash[1105]:         5000,
May 24 12:51:46 nixos bash[1105]:     ),
May 24 12:51:46 nixos bash[1105]:     preempt_shift: 6,
May 24 12:51:46 nixos bash[1105]:     cpu_pref_order: "",
May 24 12:51:46 nixos bash[1105]:     no_use_em: true,
May 24 12:51:46 nixos bash[1105]:     no_futex_boost: false,
May 24 12:51:46 nixos bash[1105]:     no_fast_lb: false,
May 24 12:51:46 nixos bash[1105]:     no_preemption: false,
May 24 12:51:46 nixos bash[1105]:     no_wake_sync: false,
May 24 12:51:46 nixos bash[1105]:     no_slice_boost: false,
May 24 12:51:46 nixos bash[1105]:     per_cpu_dsq: false,
May 24 12:51:46 nixos bash[1105]:     enable_cpu_bw: false,
May 24 12:51:46 nixos bash[1105]:     partial: false,
May 24 12:51:46 nixos bash[1105]:     no_core_compaction: true,
May 24 12:51:46 nixos bash[1105]:     no_freq_scaling: false,
May 24 12:51:46 nixos bash[1105]:     stats: None,
May 24 12:51:46 nixos bash[1105]:     monitor: None,
May 24 12:51:46 nixos bash[1105]:     monitor_sched_samples: None,
May 24 12:51:46 nixos bash[1105]:     log_level: "info",
May 24 12:51:46 nixos bash[1105]:     version: false,
May 24 12:51:46 nixos bash[1105]:     run_id: None,
May 24 12:51:46 nixos bash[1105]:     help_stats: false,
May 24 12:51:46 nixos bash[1105]:     libbpf: LibbpfOpts {
May 24 12:51:46 nixos bash[1105]:         relaxed_maps: None,
May 24 12:51:46 nixos bash[1105]:         pin_root_path: None,
May 24 12:51:46 nixos bash[1105]:         kconfig: None,
May 24 12:51:46 nixos bash[1105]:         btf_custom_path: None,
May 24 12:51:46 nixos bash[1105]:         bpf_token_path: None,
May 24 12:51:46 nixos bash[1105]:     },
May 24 12:51:46 nixos bash[1105]:     topology: None,
May 24 12:51:46 nixos bash[1105]: }
May 24 12:51:47 nixos bash[1105]: 2026-05-24T05:51:47.014920Z  INFO ThreadId(01) scx_lavd: scheds/rust/scx_lavd/src/main.rs:610: capacity bound:  1024 (25%)
May 24 12:51:47 nixos bash[1105]:   primary CPUs:  [0]
May 24 12:51:47 nixos bash[1105]:   overflow CPUs: [1, 2, 3]
May 24 12:51:47 nixos bash[1105]: 2026-05-24T05:51:47.014953Z  INFO ThreadId(01) scx_lavd: scheds/rust/scx_lavd/src/main.rs:610: capacity bound:  4096 (100%)
May 24 12:51:47 nixos bash[1105]:   primary CPUs:  [0]
May 24 12:51:47 nixos bash[1105]:   overflow CPUs: [1, 2, 3]
May 24 12:51:47 nixos bash[1105]: 2026-05-24T05:51:47.036220Z  WARN ThreadId(01) scx_utils::libbpf_logger: rust/scx_utils/src/libbpf_logger.rs:12: libbpf: btf: type [124167]: invalid referenced type ID 124693
May 24 12:51:47 nixos bash[1105]: 2026-05-24T05:51:47.036251Z  WARN ThreadId(01) scx_utils::libbpf_logger: rust/scx_utils/src/libbpf_logger.rs:12: libbpf: failed to load module [autofs4]'s BTF object #2: -EINVAL
May 24 12:51:47 nixos bash[1105]: 2026-05-24T05:51:47.036260Z  WARN ThreadId(01) scx_utils::libbpf_logger: rust/scx_utils/src/libbpf_logger.rs:12: libbpf: extern (var ksym) 'hw_pressure': not found in kernel BTF
May 24 12:51:47 nixos bash[1105]: 2026-05-24T05:51:47.036532Z  WARN ThreadId(01) scx_utils::libbpf_logger: rust/scx_utils/src/libbpf_logger.rs:12: libbpf: failed to load BPF skeleton 'bpf_bpf': -EINVAL
May 24 12:51:47 nixos bash[1105]: Error: Failed to load BPF program
May 24 12:51:47 nixos bash[1105]: Caused by:
May 24 12:51:47 nixos bash[1105]:     Invalid argument (os error 22)
May 24 12:51:47 nixos systemd[1]: scx.service: Main process exited, code=exited, status=1/FAILURE
May 24 12:51:47 nixos systemd[1]: scx.service: Failed with result 'exit-code'.
May 24 12:51:47 nixos systemd[1]: scx.service: Consumed 206ms CPU time over 471ms wall clock time, 55.6M memory peak, 5.7M read from disk.
May 24 12:51:47 nixos systemd[1]: scx.service: Scheduled restart job, restart counter is at 1.
May 24 12:51:47 nixos systemd[1]: Started SCX scheduler daemon.
May 24 12:51:47 nixos bash[1322]: 2026-05-24T05:51:47.200623Z  INFO ThreadId(01) scx_lavd: scheds/rust/scx_lavd/src/main.rs:353: Performance mode is enabled.
May 24 12:51:47 nixos bash[1322]: 2026-05-24T05:51:47.200824Z  INFO ThreadId(01) scx_lavd: scheds/rust/scx_lavd/src/main.rs:377: Energy model won't be used for CPU preference order.
May 24 12:51:47 nixos bash[1322]: 2026-05-24T05:51:47.200832Z  INFO ThreadId(01) scx_lavd: scheds/rust/scx_lavd/src/main.rs:390: Pinned task slice mode is enabled (5000 us). Pinned tasks will use per-CPU DSQs.
May 24 12:51:47 nixos bash[1322]: 2026-05-24T05:51:47.200837Z  INFO ThreadId(01) scx_lavd: scheds/rust/scx_lavd/src/main.rs:1062: Opts {
May 24 12:51:47 nixos bash[1322]:     verbose: 0,
May 24 12:51:47 nixos bash[1322]:     autopilot: false,
May 24 12:51:47 nixos bash[1322]:     autopower: false,
May 24 12:51:47 nixos bash[1322]:     performance: true,
May 24 12:51:47 nixos bash[1322]:     powersave: false,
May 24 12:51:47 nixos bash[1322]:     balanced: false,
May 24 12:51:47 nixos bash[1322]:     slice_max_us: 5000,
May 24 12:51:47 nixos bash[1322]:     slice_min_us: 500,
May 24 12:51:47 nixos bash[1322]:     lat_load_target_pct: 100,
May 24 12:51:47 nixos bash[1322]:     mig_delta_pct: 0,
May 24 12:51:47 nixos bash[1322]:     lb_low_util_pct: 25,
May 24 12:51:47 nixos bash[1322]:     lb_local_dsq_util_pct: 10,
May 24 12:51:47 nixos bash[1322]:     pinned_slice_us: Some(
May 24 12:51:47 nixos bash[1322]:         5000,
May 24 12:51:47 nixos bash[1322]:     ),
May 24 12:51:47 nixos bash[1322]:     preempt_shift: 6,
May 24 12:51:47 nixos bash[1322]:     cpu_pref_order: "",
May 24 12:51:47 nixos bash[1322]:     no_use_em: true,
May 24 12:51:47 nixos bash[1322]:     no_futex_boost: false,
May 24 12:51:47 nixos bash[1322]:     no_fast_lb: false,
May 24 12:51:47 nixos bash[1322]:     no_preemption: false,
May 24 12:51:47 nixos bash[1322]:     no_wake_sync: false,
May 24 12:51:47 nixos bash[1322]:     no_slice_boost: false,
May 24 12:51:47 nixos bash[1322]:     per_cpu_dsq: false,
May 24 12:51:47 nixos bash[1322]:     enable_cpu_bw: false,
May 24 12:51:47 nixos bash[1322]:     partial: false,
May 24 12:51:47 nixos bash[1322]:     no_core_compaction: true,
May 24 12:51:47 nixos bash[1322]:     no_freq_scaling: false,
May 24 12:51:47 nixos bash[1322]:     stats: None,
May 24 12:51:47 nixos bash[1322]:     monitor: None,
May 24 12:51:47 nixos bash[1322]:     monitor_sched_samples: None,
May 24 12:51:47 nixos bash[1322]:     log_level: "info",
May 24 12:51:47 nixos bash[1322]:     version: false,
May 24 12:51:47 nixos bash[1322]:     run_id: None,
May 24 12:51:47 nixos bash[1322]:     help_stats: false,
May 24 12:51:47 nixos bash[1322]:     libbpf: LibbpfOpts {
May 24 12:51:47 nixos bash[1322]:         relaxed_maps: None,
May 24 12:51:47 nixos bash[1322]:         pin_root_path: None,
May 24 12:51:47 nixos bash[1322]:         kconfig: None,
May 24 12:51:47 nixos bash[1322]:         btf_custom_path: None,
May 24 12:51:47 nixos bash[1322]:         bpf_token_path: None,
May 24 12:51:47 nixos bash[1322]:     },
May 24 12:51:47 nixos bash[1322]:     topology: None,
May 24 12:51:47 nixos bash[1322]: }
May 24 12:51:47 nixos bash[1322]: 2026-05-24T05:51:47.344350Z  INFO ThreadId(01) scx_lavd: scheds/rust/scx_lavd/src/main.rs:610: capacity bound:  1024 (25%)
May 24 12:51:47 nixos bash[1322]:   primary CPUs:  [0]
May 24 12:51:47 nixos bash[1322]:   overflow CPUs: [1, 2, 3]
May 24 12:51:47 nixos bash[1322]: 2026-05-24T05:51:47.344374Z  INFO ThreadId(01) scx_lavd: scheds/rust/scx_lavd/src/main.rs:610: capacity bound:  4096 (100%)
May 24 12:51:47 nixos bash[1322]:   primary CPUs:  [0]
May 24 12:51:47 nixos bash[1322]:   overflow CPUs: [1, 2, 3]
May 24 12:51:47 nixos bash[1322]: 2026-05-24T05:51:47.362464Z  WARN ThreadId(01) scx_utils::libbpf_logger: rust/scx_utils/src/libbpf_logger.rs:12: libbpf: btf: type [124167]: invalid referenced type ID 124693
May 24 12:51:47 nixos bash[1322]: 2026-05-24T05:51:47.362488Z  WARN ThreadId(01) scx_utils::libbpf_logger: rust/scx_utils/src/libbpf_logger.rs:12: libbpf: failed to load module [autofs4]'s BTF object #2: -EINVAL
May 24 12:51:47 nixos bash[1322]: 2026-05-24T05:51:47.362497Z  WARN ThreadId(01) scx_utils::libbpf_logger: rust/scx_utils/src/libbpf_logger.rs:12: libbpf: extern (var ksym) 'hw_pressure': not found in kernel BTF
May 24 12:51:47 nixos bash[1322]: 2026-05-24T05:51:47.362564Z  WARN ThreadId(01) scx_utils::libbpf_logger: rust/scx_utils/src/libbpf_logger.rs:12: libbpf: failed to load BPF skeleton 'bpf_bpf': -EINVAL
May 24 12:51:47 nixos bash[1322]: Error: Failed to load BPF program
May 24 12:51:47 nixos bash[1322]: Caused by:
May 24 12:51:47 nixos bash[1322]:     Invalid argument (os error 22)
May 24 12:51:47 nixos systemd[1]: scx.service: Main process exited, code=exited, status=1/FAILURE
May 24 12:51:47 nixos systemd[1]: scx.service: Failed with result 'exit-code'.
May 24 12:51:47 nixos systemd[1]: scx.service: Scheduled restart job, restart counter is at 2.
May 24 12:51:47 nixos systemd[1]: scx.service: Start request repeated too quickly.
May 24 12:51:47 nixos systemd[1]: scx.service: Failed with result 'start-limit-hit'.
May 24 12:51:47 nixos systemd[1]: Failed to start SCX scheduler daemon.
May 24 16:18:05 nixos systemd[1]: Started SCX scheduler daemon.
May 24 16:18:05 nixos bash[25893]: 2026-05-24T09:18:05.862911Z  INFO ThreadId(01) scx_lavd: scheds/rust/scx_lavd/src/main.rs:353: Performance mode is enabled.
May 24 16:18:05 nixos bash[25893]: 2026-05-24T09:18:05.863131Z  INFO ThreadId(01) scx_lavd: scheds/rust/scx_lavd/src/main.rs:377: Energy model won't be used for CPU preference order.
May 24 16:18:05 nixos bash[25893]: 2026-05-24T09:18:05.863138Z  INFO ThreadId(01) scx_lavd: scheds/rust/scx_lavd/src/main.rs:390: Pinned task slice mode is enabled (5000 us). Pinned tasks will use per-CPU DSQs.
May 24 16:18:05 nixos bash[25893]: 2026-05-24T09:18:05.863144Z  INFO ThreadId(01) scx_lavd: scheds/rust/scx_lavd/src/main.rs:1062: Opts {
May 24 16:18:05 nixos bash[25893]:     verbose: 0,
May 24 16:18:05 nixos bash[25893]:     autopilot: false,
May 24 16:18:05 nixos bash[25893]:     autopower: false,
May 24 16:18:05 nixos bash[25893]:     performance: true,
May 24 16:18:05 nixos bash[25893]:     powersave: false,
May 24 16:18:05 nixos bash[25893]:     balanced: false,
May 24 16:18:05 nixos bash[25893]:     slice_max_us: 5000,
May 24 16:18:05 nixos bash[25893]:     slice_min_us: 500,
May 24 16:18:05 nixos bash[25893]:     lat_load_target_pct: 100,
May 24 16:18:05 nixos bash[25893]:     mig_delta_pct: 0,
May 24 16:18:05 nixos bash[25893]:     lb_low_util_pct: 25,
May 24 16:18:05 nixos bash[25893]:     lb_local_dsq_util_pct: 10,
May 24 16:18:05 nixos bash[25893]:     pinned_slice_us: Some(
May 24 16:18:05 nixos bash[25893]:         5000,
May 24 16:18:05 nixos bash[25893]:     ),
May 24 16:18:05 nixos bash[25893]:     preempt_shift: 6,
May 24 16:18:05 nixos bash[25893]:     cpu_pref_order: "",
May 24 16:18:05 nixos bash[25893]:     no_use_em: true,
May 24 16:18:05 nixos bash[25893]:     no_futex_boost: false,
May 24 16:18:05 nixos bash[25893]:     no_fast_lb: false,
May 24 16:18:05 nixos bash[25893]:     no_preemption: false,
May 24 16:18:05 nixos bash[25893]:     no_wake_sync: false,
May 24 16:18:05 nixos bash[25893]:     no_slice_boost: false,
May 24 16:18:05 nixos bash[25893]:     per_cpu_dsq: false,
May 24 16:18:05 nixos bash[25893]:     enable_cpu_bw: false,
May 24 16:18:05 nixos bash[25893]:     partial: false,
May 24 16:18:05 nixos bash[25893]:     no_core_compaction: true,
May 24 16:18:05 nixos bash[25893]:     no_freq_scaling: false,
May 24 16:18:05 nixos bash[25893]:     stats: None,
May 24 16:18:05 nixos bash[25893]:     monitor: None,
May 24 16:18:05 nixos bash[25893]:     monitor_sched_samples: None,
May 24 16:18:05 nixos bash[25893]:     log_level: "info",
May 24 16:18:05 nixos bash[25893]:     version: false,
May 24 16:18:05 nixos bash[25893]:     run_id: None,
May 24 16:18:05 nixos bash[25893]:     help_stats: false,
May 24 16:18:05 nixos bash[25893]:     libbpf: LibbpfOpts {
May 24 16:18:05 nixos bash[25893]:         relaxed_maps: None,
May 24 16:18:05 nixos bash[25893]:         pin_root_path: None,
May 24 16:18:05 nixos bash[25893]:         kconfig: None,
May 24 16:18:05 nixos bash[25893]:         btf_custom_path: None,
May 24 16:18:05 nixos bash[25893]:         bpf_token_path: None,
May 24 16:18:05 nixos bash[25893]:     },
May 24 16:18:05 nixos bash[25893]:     topology: None,
May 24 16:18:05 nixos bash[25893]: }
May 24 16:18:06 nixos bash[25893]: 2026-05-24T09:18:06.191352Z  INFO ThreadId(01) scx_lavd: scheds/rust/scx_lavd/src/main.rs:610: capacity bound:  1024 (25%)
May 24 16:18:06 nixos bash[25893]:   primary CPUs:  [0]
May 24 16:18:06 nixos bash[25893]:   overflow CPUs: [1, 2, 3]
May 24 16:18:06 nixos bash[25893]: 2026-05-24T09:18:06.191383Z  INFO ThreadId(01) scx_lavd: scheds/rust/scx_lavd/src/main.rs:610: capacity bound:  4096 (100%)
May 24 16:18:06 nixos bash[25893]:   primary CPUs:  [0]
May 24 16:18:06 nixos bash[25893]:   overflow CPUs: [1, 2, 3]
May 24 16:18:06 nixos bash[25893]: 2026-05-24T09:18:06.232159Z  WARN ThreadId(01) scx_utils::libbpf_logger: rust/scx_utils/src/libbpf_logger.rs:12: libbpf: btf: type [124167]: invalid referenced type ID 124693
May 24 16:18:06 nixos bash[25893]: 2026-05-24T09:18:06.232195Z  WARN ThreadId(01) scx_utils::libbpf_logger: rust/scx_utils/src/libbpf_logger.rs:12: libbpf: failed to load module [autofs4]'s BTF object #2: -EINVAL
May 24 16:18:06 nixos bash[25893]: 2026-05-24T09:18:06.232204Z  WARN ThreadId(01) scx_utils::libbpf_logger: rust/scx_utils/src/libbpf_logger.rs:12: libbpf: extern (var ksym) 'hw_pressure': not found in kernel BTF
May 24 16:18:06 nixos bash[25893]: 2026-05-24T09:18:06.232286Z  WARN ThreadId(01) scx_utils::libbpf_logger: rust/scx_utils/src/libbpf_logger.rs:12: libbpf: failed to load BPF skeleton 'bpf_bpf': -EINVAL
May 24 16:18:06 nixos bash[25893]: Error: Failed to load BPF program
May 24 16:18:06 nixos bash[25893]: Caused by:
May 24 16:18:06 nixos bash[25893]:     Invalid argument (os error 22)
May 24 16:18:06 nixos systemd[1]: scx.service: Main process exited, code=exited, status=1/FAILURE
May 24 16:18:06 nixos systemd[1]: scx.service: Failed with result 'exit-code'.
May 24 16:18:06 nixos systemd[1]: scx.service: Consumed 213ms CPU time over 579ms wall clock time, 55.1M memory peak, 4.9M read from disk.
May 24 16:18:06 nixos systemd[1]: scx.service: Scheduled restart job, restart counter is at 1.
May 24 16:18:06 nixos systemd[1]: Started SCX scheduler daemon.
May 24 16:18:06 nixos bash[26013]: 2026-05-24T09:18:06.374692Z  INFO ThreadId(01) scx_lavd: scheds/rust/scx_lavd/src/main.rs:353: Performance mode is enabled.
May 24 16:18:06 nixos bash[26013]: 2026-05-24T09:18:06.374905Z  INFO ThreadId(01) scx_lavd: scheds/rust/scx_lavd/src/main.rs:377: Energy model won't be used for CPU preference order.
May 24 16:18:06 nixos bash[26013]: 2026-05-24T09:18:06.374913Z  INFO ThreadId(01) scx_lavd: scheds/rust/scx_lavd/src/main.rs:390: Pinned task slice mode is enabled (5000 us). Pinned tasks will use per-CPU DSQs.
May 24 16:18:06 nixos bash[26013]: 2026-05-24T09:18:06.374919Z  INFO ThreadId(01) scx_lavd: scheds/rust/scx_lavd/src/main.rs:1062: Opts {
May 24 16:18:06 nixos bash[26013]:     verbose: 0,
May 24 16:18:06 nixos bash[26013]:     autopilot: false,
May 24 16:18:06 nixos bash[26013]:     autopower: false,
May 24 16:18:06 nixos bash[26013]:     performance: true,
May 24 16:18:06 nixos bash[26013]:     powersave: false,
May 24 16:18:06 nixos bash[26013]:     balanced: false,
May 24 16:18:06 nixos bash[26013]:     slice_max_us: 5000,
May 24 16:18:06 nixos bash[26013]:     slice_min_us: 500,
May 24 16:18:06 nixos bash[26013]:     lat_load_target_pct: 100,
May 24 16:18:06 nixos bash[26013]:     mig_delta_pct: 0,
May 24 16:18:06 nixos bash[26013]:     lb_low_util_pct: 25,
May 24 16:18:06 nixos bash[26013]:     lb_local_dsq_util_pct: 10,
May 24 16:18:06 nixos bash[26013]:     pinned_slice_us: Some(
May 24 16:18:06 nixos bash[26013]:         5000,
May 24 16:18:06 nixos bash[26013]:     ),
May 24 16:18:06 nixos bash[26013]:     preempt_shift: 6,
May 24 16:18:06 nixos bash[26013]:     cpu_pref_order: "",
May 24 16:18:06 nixos bash[26013]:     no_use_em: true,
May 24 16:18:06 nixos bash[26013]:     no_futex_boost: false,
May 24 16:18:06 nixos bash[26013]:     no_fast_lb: false,
May 24 16:18:06 nixos bash[26013]:     no_preemption: false,
May 24 16:18:06 nixos bash[26013]:     no_wake_sync: false,
May 24 16:18:06 nixos bash[26013]:     no_slice_boost: false,
May 24 16:18:06 nixos bash[26013]:     per_cpu_dsq: false,
May 24 16:18:06 nixos bash[26013]:     enable_cpu_bw: false,
May 24 16:18:06 nixos bash[26013]:     partial: false,
May 24 16:18:06 nixos bash[26013]:     no_core_compaction: true,
May 24 16:18:06 nixos bash[26013]:     no_freq_scaling: false,
May 24 16:18:06 nixos bash[26013]:     stats: None,
May 24 16:18:06 nixos bash[26013]:     monitor: None,
May 24 16:18:06 nixos bash[26013]:     monitor_sched_samples: None,
May 24 16:18:06 nixos bash[26013]:     log_level: "info",
May 24 16:18:06 nixos bash[26013]:     version: false,
May 24 16:18:06 nixos bash[26013]:     run_id: None,
May 24 16:18:06 nixos bash[26013]:     help_stats: false,
May 24 16:18:06 nixos bash[26013]:     libbpf: LibbpfOpts {
May 24 16:18:06 nixos bash[26013]:         relaxed_maps: None,
May 24 16:18:06 nixos bash[26013]:         pin_root_path: None,
May 24 16:18:06 nixos bash[26013]:         kconfig: None,
May 24 16:18:06 nixos bash[26013]:         btf_custom_path: None,
May 24 16:18:06 nixos bash[26013]:         bpf_token_path: None,
May 24 16:18:06 nixos bash[26013]:     },
May 24 16:18:06 nixos bash[26013]:     topology: None,
May 24 16:18:06 nixos bash[26013]: }
May 24 16:18:06 nixos bash[26013]: 2026-05-24T09:18:06.562526Z  INFO ThreadId(01) scx_lavd: scheds/rust/scx_lavd/src/main.rs:610: capacity bound:  1024 (25%)
May 24 16:18:06 nixos bash[26013]:   primary CPUs:  [0]
May 24 16:18:06 nixos bash[26013]:   overflow CPUs: [1, 2, 3]
May 24 16:18:06 nixos bash[26013]: 2026-05-24T09:18:06.562729Z  INFO ThreadId(01) scx_lavd: scheds/rust/scx_lavd/src/main.rs:610: capacity bound:  4096 (100%)
May 24 16:18:06 nixos bash[26013]:   primary CPUs:  [0]
May 24 16:18:06 nixos bash[26013]:   overflow CPUs: [1, 2, 3]
May 24 16:18:06 nixos bash[26013]: 2026-05-24T09:18:06.587079Z  WARN ThreadId(01) scx_utils::libbpf_logger: rust/scx_utils/src/libbpf_logger.rs:12: libbpf: btf: type [124167]: invalid referenced type ID 124693
May 24 16:18:06 nixos bash[26013]: 2026-05-24T09:18:06.587110Z  WARN ThreadId(01) scx_utils::libbpf_logger: rust/scx_utils/src/libbpf_logger.rs:12: libbpf: failed to load module [autofs4]'s BTF object #2: -EINVAL
May 24 16:18:06 nixos bash[26013]: 2026-05-24T09:18:06.587119Z  WARN ThreadId(01) scx_utils::libbpf_logger: rust/scx_utils/src/libbpf_logger.rs:12: libbpf: extern (var ksym) 'hw_pressure': not found in kernel BTF
May 24 16:18:06 nixos bash[26013]: 2026-05-24T09:18:06.587205Z  WARN ThreadId(01) scx_utils::libbpf_logger: rust/scx_utils/src/libbpf_logger.rs:12: libbpf: failed to load BPF skeleton 'bpf_bpf': -EINVAL
May 24 16:18:06 nixos bash[26013]: Error: Failed to load BPF program
May 24 16:18:06 nixos bash[26013]: Caused by:
May 24 16:18:06 nixos bash[26013]:     Invalid argument (os error 22)
May 24 16:18:06 nixos systemd[1]: scx.service: Main process exited, code=exited, status=1/FAILURE
May 24 16:18:06 nixos systemd[1]: scx.service: Failed with result 'exit-code'.
May 24 16:18:06 nixos systemd[1]: scx.service: Scheduled restart job, restart counter is at 2.
May 24 16:18:06 nixos systemd[1]: scx.service: Start request repeated too quickly.
May 24 16:18:06 nixos systemd[1]: scx.service: Failed with result 'start-limit-hit'.
May 24 16:18:06 nixos systemd[1]: Failed to start SCX scheduler daemon.
lines 204-268/268 (END)
```
