From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: scx_full: scx_lavd and scx_bpfland fail to load BPF program on Linux 7.0.10
Date: Sun, 24 May 2026 15:22:51 +0000
Message-ID: <523534.c4529145468@nixpkgs.nixlore.dev>
In-Reply-To: <523534@nixpkgs.nixlore.dev>
References: <523534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/523534#issuecomment-4529145468
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
● scx.service - SCX scheduler daemon
     Loaded: loaded (/etc/systemd/system/scx.service; enabled; preset: ignored)
     Active: active (running) since Sun 2026-05-24 20:24:18 IST; 27min ago
 Invocation: 79a0f7cbd98c4dcf99d95e1e4c24ab74
   Main PID: 1340 (scx_lavd)
         IP: 0B in, 0B out
         IO: 60.3M read, 0B written
      Tasks: 4 (limit: 18015)
     Memory: 37.5M (peak: 207.2M, swap: 25.8M, swap peak: 25.8M, zswap: 3.3M)
        CPU: 2.109s
     CGroup: /system.slice/scx.service
             └─1340 /nix/store/43i8ca271fwr78vd0xg2cls4fsn08gda-scx_full-1.1.1/bin/scx_lavd --performance

May 24 20:24:18 Ainz-NIX bash[1340]:   overflow CPUs: [7, 3, 9, 0, 6, 5, 11, 4, 10, 2, 8]
May 24 20:24:18 Ainz-NIX bash[1340]: 2026-05-24T14:54:18.358072Z  INFO ThreadId(01) scx_lavd: scheds/rust/scx_lavd/src/main.rs:610: capacity bound:  11732 (100%)
May 24 20:24:18 Ainz-NIX bash[1340]:   primary CPUs:  [1]
May 24 20:24:18 Ainz-NIX bash[1340]:   overflow CPUs: [3, 0, 5, 4, 2, 7, 9, 6, 11, 10, 8]
May 24 20:24:18 Ainz-NIX bash[1340]: 2026-05-24T14:54:18.373180Z  INFO ThreadId(01) scx_utils::libbpf_logger: rust/scx_utils/src/libbpf_logger.rs:11: libbpf: struct_ops lavd_ops: member sub_attach not found in kernel, skipping it as it's set to zero
May 24 20:24:18 Ainz-NIX bash[1340]: 2026-05-24T14:54:18.373192Z  INFO ThreadId(01) scx_utils::libbpf_logger: rust/scx_utils/src/libbpf_logger.rs:11: libbpf: struct_ops lavd_ops: member sub_detach not found in kernel, skipping it as it's set to zero
May 24 20:24:18 Ainz-NIX bash[1340]: 2026-05-24T14:54:18.373199Z  INFO ThreadId(01) scx_utils::libbpf_logger: rust/scx_utils/src/libbpf_logger.rs:11: libbpf: struct_ops lavd_ops: member sub_cgroup_id not found in kernel, skipping it as it's set to zero
May 24 20:24:20 Ainz-NIX bash[1340]: 2026-05-24T14:54:20.323489Z  WARN ThreadId(01) scx_utils::libbpf_logger: rust/scx_utils/src/libbpf_logger.rs:12: libbpf: map 'lavd_ops': BPF map skeleton link is uninitialized
May 24 20:24:20 Ainz-NIX bash[1340]: 2026-05-24T14:54:20.361551Z  INFO ThreadId(01) scx_lavd: scheds/rust/scx_lavd/src/main.rs:1095: scx_lavd scheduler is initialized (build ID: 1.1.1 x86_64-unknown-linux-gnu)
May 24 20:24:20 Ainz-NIX bash[1340]: 2026-05-24T14:54:20.361566Z  INFO ThreadId(01) scx_lavd: scheds/rust/scx_lavd/src/main.rs:1099: scx_lavd scheduler starts running.
(END)
```

Works fine with 6.0.9.
