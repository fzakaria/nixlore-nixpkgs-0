From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: linux-builder-vz: kernel crashes and vzvm spins all cores at 100% until killed
Date: Sat, 29 Aug 2026 01:43:57 +0000
Message-ID: <557576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/557576
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

I'm trying linux-builder-vz, and I'm hitting a bunch of issues. This bug report is for an issue I've experienced multiple times whereas the builder kernel crashes, VM gets wedged and vzvm spins all cores at ~100% until the builder is stopped.

I hit this issue a few times after machine sleep (lid close) and thought maybe it's related to sleep; but now I also hit it once with no sleep since the VM was started. So this is not the issue.

### Steps to reproduce

Start the builder. Give it some time. Observe all cores dedicated to the builder cooking at 100%.

### Expected behaviour

It works.

### Screenshots

_No response_

### Relevant log output

```console
[vzvm] guest started

  Booting initrd of NixOS 26.11 (Zokor) (Initrd).
  Welcome to NixOS 26.11 (Zokor)!
  [  OK  ] Started SSH Daemon.
  [  OK  ] Reached target Multi-User System.

  [builder@nixos:~]$ [  981.230999] Unable to handle kernel NULL pointer dereference
  at virtual address 0000000000000000
  [  981.231738] Mem abort info:
  [  981.231821]   ESR = 0x0000000086000004
  [  981.231911]   EC = 0x21: IABT (current EL), IL = 32 bits
  [  981.232010]   SET = 0, FnV = 0
  [  981.232095]   EA = 0, S1PTW = 0
  [  981.232203]   FSC = 0x04: level 0 translation fault
  [  981.232321] user pgtable: 4k pages, 48-bit VAs, pgdp=0000000105b88000
  [  981.232432] [0000000000000000] pgd=0000000000000000, p4d=0000000000000000
  [  981.232653] Internal error: Oops: 0000000086000004 [#1] SMP
  [  981.232768] Modules linked in: cfg80211 rfkill 8021q garp mrp stp llc polyval_ce
  sm4 sha3_ce xt_conntrack nf_conntrack nf_defrag_ipv6 nf_defrag_ipv4 xt_tcpudp
  [  981.232883] Unable to handle kernel paging request at virtual address
  fffffffffffffff8
  [  981.233083] Mem abort info:
  [  981.233111]   ESR = 0x0000000096000006
  [  981.233152]   EC = 0x25: DABT (current EL), IL = 32 bits
  [  981.233198]   SET = 0, FnV = 0
  [  981.233240]   EA = 0, S1PTW = 0
  [  981.233269]   FSC = 0x06: level 2 translation fault
  [  981.233380] Data abort info:
  [  981.233468]   ISV = 0, ISS = 0x00000006, ISS2 = 0x00000000
  [  981.233560]   CM = 0, WnR = 0, TnD = 0, TagAccess = 0
  [  981.233668]   GCS = 0, Overlay = 0, DirtyBit = 0, Xs = 0
  [  981.233747] swapper pgtable: 4k pages, 48-bit VAs, pgdp=00000000731ba000
  [  981.233844] [fffffffffffffff8] pgd=0000000000000000, p4d=0000000073d50403,
  pud=0000000073d51403, pmd=0000000000000000

  [  996.031716] watchdog: CPU7: Watchdog detected hard LOCKUP on cpu 0
  [ 1002.243715] rcu: INFO: rcu_sched detected stalls on CPUs/tasks:
  [ 1002.244125] rcu:  0-...0: (13 ticks this GP) idle=54ac/1/0x4000000000000006
  softirq=2719/2719 fqs=2336
  [ 1002.244158] rcu:  (detected by 4, t=5252 jiffies, g=3117, q=39 ncpus=8)
  [ 1012.283233] rcu: rcu_sched kthread timer wakeup didn't happen for 2508 jiffies!
  g3117 f0x0 RCU_GP_WAIT_FQS(5) ->state=0x402
  [ 1012.283443] rcu:  Possible timer handling issue on cpu=4 timer-softirq=5332
  [ 1012.283480] rcu: rcu_sched kthread starved for 2509 jiffies! g3117 f0x0
  RCU_GP_WAIT_FQS(5) ->state=0x402 ->cpu=4
  [ 1012.283528] rcu:  Unless rcu_sched kthread gets sufficient CPU time, OOM is now
  expected behavior.
  [ 1012.283567] rcu: RCU grace-period kthread stack dump:
  [ 1012.283588] task:rcu_sched state:I stack:0 pid:16 tgid:16 ppid:2
  task_flags:0x208040 flags:0x00000010
  [ 1012.283648] Call trace:
  [ 1012.283671]  __switch_to+0xfc/0x1c8 (T)
  [ 1012.283740]  __schedule+0x3e8/0x15d0
  [ 1012.283761]  schedule+0x3c/0xe8
  [ 1012.283787]  schedule_timeout+0x88/0x128
  [ 1012.283807]  rcu_gp_fqs_loop+0xfc/0x6a8
  [ 1012.283846]  rcu_gp_kthread+0x238/0x2b8
  [ 1012.283868]  kthread+0x148/0x250
  [ 1012.283896]  ret_from_fork+0x10/0x20

  [ 1012.283947] CPU: 4 UID: 0 PID: 0 Comm: swapper/4 Not tainted 6.18.45 #1-NixOS
  PREEMPTLAZY
  [ 1012.284021] pstate: 41400005 (nZcv daif +PAN -UAO -TCO +DIT -SSBS BTYPE=--)
  [ 1012.284044] pc : default_idle_call+0x34/0x140
  [ 1012.284069] lr : default_idle_call+0x28/0x140
  [ 1012.284085] sp : ffff80008021be10
  [ 1012.284467] Call trace:
  [ 1012.284479]  default_idle_call+0x34/0x140 (P)
  [ 1012.284501]  do_idle+0x268/0x2c0
  [ 1012.284524]  cpu_startup_entry+0x3c/0x50
  [ 1012.284545]  secondary_start_kernel+0x134/0x160
  [ 1012.284575]  __secondary_switched+0xc0/0xc8

  [ 1020.031758] watchdog: CPU6: Watchdog detected hard LOCKUP on cpu 7
  [ 1032.031747] watchdog: CPU5: Watchdog detected hard LOCKUP on cpu 6
  [ 1052.031775] watchdog: CPU4: Watchdog detected hard LOCKUP on cpu 5
  [ 1068.031768] watchdog: CPU3: Watchdog detected hard LOCKUP on cpu 4
  [ 1080.036005] watchdog: CPU2: Watchdog detected hard LOCKUP on cpu 3
  [ 1108.031700] watchdog: CPU1: Watchdog detected hard LOCKUP on cpu 2
```

### Additional context

I have nested virt on. Also cores = 8.

```
    nix.linux-builder = {
      enable = true;
      maxJobs = 4;
      package = pkgs.darwin.linux-builder-vz;
      systems = [
        "aarch64-linux"
        "x86_64-linux"
      ];
      supportedFeatures = [
        "benchmark"
        "big-parallel"
        "kvm"
        "nixos-test"
      ];
      config.virtualisation.cores = 8;
      config.virtualisation.memorySize = lib.mkForce 8192;
      config.virtualisation.vz.nestedVirtualization = true;
    };
```

### System metadata

```
 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.5.0, macOS 26.5.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.35.2`
 - nixpkgs: `/nix/store/d229m3yxxihbrddsj15nkwbyy4r77jya-source`
```

My system is primarily release-26.05 but I pull linux-builder-vz from unstable (it's not backported to 26.05).

### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers

@tfc 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/557576
