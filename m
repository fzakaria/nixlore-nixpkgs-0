From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: linuxKernel.packages.linux: processes hang after running elixir process
Date: Thu, 18 Sep 2025 05:40:29 +0000
Message-ID: <443950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/443950
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

I run an Elixir process, after a while it hangs. If I try to run "ps" it also hangs.

Looking at dmesg, I see stack traces like:

It seems after this happens I have to force reset the computer for it to come good.

ChatGPT suggests trying a 6.6 kernel, will try.

### Steps to reproduce

No idea yet :-)

Running an elxir process that copies files from zfs to cifs mount seems to do it.

### Expected behaviour

Processes shouldn't hang.

### Screenshots

_No response_

### Relevant log output
```console
[128156.797839] INFO: task identify:768219 blocked for more than 737 seconds.
[128156.797846]       Tainted: P           O       6.12.44 #1-NixOS
[128156.797847] "echo 0 > /proc/sys/kernel/hung_task_timeout_secs" disables this message.
[128156.797849] task:identify        state:D stack:0     pid:768219 tgid:768219 ppid:765611 flags:0x00000002
[128156.797853] Call Trace:
[128156.797854]  <TASK>
[128156.797858]  __schedule+0x426/0x12d0
[128156.797863]  ? __refill_stock+0x87/0xa0
[128156.797866]  ? refill_stock+0x1a/0x40
[128156.797868]  ? try_charge_memcg+0x5e8/0x640
[128156.797870]  schedule+0x27/0xf0
[128156.797873]  schedule_preempt_disabled+0x15/0x30
[128156.797875]  rwsem_down_write_slowpath+0x1d9/0x610
[128156.797878]  down_write+0x6a/0x70
[128156.797879]  __split_vma+0x1d7/0x350
[128156.797883]  vms_gather_munmap_vmas+0xbc/0x2d0
[128156.797886]  do_vmi_align_munmap+0x165/0x260
[128156.797891]  do_vmi_munmap+0xd0/0x1b0
[128156.797894]  __vm_munmap+0xa8/0x180
[128156.797897]  __x64_sys_munmap+0x1b/0x30
[128156.797899]  do_syscall_64+0xb7/0x210
[128156.797903]  entry_SYSCALL_64_after_hwframe+0x77/0x7f
[128156.797906] RIP: 0033:0x7f89d707e31b
[128156.797937] RSP: 002b:00007ffc692a4e18 EFLAGS: 00000206 ORIG_RAX: 000000000000000b
[128156.797940] RAX: ffffffffffffffda RBX: fffffffffffffdd8 RCX: 00007f89d707e31b
[128156.797941] RDX: 0000000000000000 RSI: 0000000000681000 RDI: 00007f899e2f1000
[128156.797942] RBP: 0000000000000002 R08: 0000000000681000 R09: 0000000000000000
[128156.797943] R10: 0000000000000000 R11: 0000000000000206 R12: 00007f89c698c010
[128156.797944] R13: 0000000010eaacd0 R14: 0000000000000000 R15: 0000000000000000
[128156.797946]  </TASK>
```
### Additional context

Might be related to ZFS? Not really sure here. But filesystem which Elixir process is accessing is ZFS.

Also note that Firefox is randomly crashing on this computer (that might be completely unrelated but just in case it isn't...)

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.44, NixOS, 25.05 (Warbler), 25.05.20250904.fe83bbd`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/store/7xjjbj14r58g4k9iihcrb9r6j6ib9mi2-source`

### Notify maintainers

@K900

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/443950
