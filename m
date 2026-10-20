From: "b1tflyyyy" <b1tflyyyy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: linuxPackages.nvidia_x11: x86-64 nvidia-powerd.service SEGV
Date: Tue, 20 Oct 2026 14:47:01 +0000
Message-ID: <576435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/576435
X-GitHub-Login: b1tflyyyy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

After system update nvidia-powerd failed to start with SIGSEGV error.
nvidia-smi fails as well with SIGSEGV (Address boundary error).

Probably the cause is some bug in patchelf (Related issue #576412).

### Steps to reproduce

Update the system.

### Minimal reproducer

```nix

```

### Expected behaviour

It should not fail (both nvidia-smi + nvidia powerd service)

### Screenshots

_No response_

### Relevant log output

```console
~ ❯ systemctl status nvidia-powerd
× nvidia-powerd.service - nvidia-powerd service
× nvidia-powerd.service - nvidia-powerd service
     Loaded: loaded (/etc/systemd/system/nvidia-powerd.service; enabled; preset: ignored)
     Active: failed (Result: core-dump) since Tue 2026-10-20 16:28:30 CEST; 4min 42s ago
 Invocation: 451fccdf7d0a49b5a71b5fe4d1a88ad5
    Process: 19020 ExecStart=/nix/store/liy6bd3ijqgc7pnr8mfh4zx6cig7fr8h-nvidia-x11-615.78.08-bin/bin/nvidia-powerd (code=dumped, signal=SEGV)
   Main PID: 19020 (code=dumped, signal=SEGV)
         IP: 0B in, 0B out
         IO: 0B read, 0B written
   Mem peak: 2.2M
        CPU: 9ms

Oct 20 16:28:30 trueswag systemd[1]: Starting nvidia-powerd service...
Oct 20 16:28:30 trueswag systemd-coredump[19022]: [🡕] Process 19020 (nvidia-powerd) of user 0 dumped core.
                                                  
                                                  Module /nix/store/liy6bd3ijqgc7pnr8mfh4zx6cig7fr8h-nvidia-x11-615.78.08-bin/bin/nvidia-powerd without build-id.
                                                  Stack trace of thread 19020:
                                                  #0  0x0000745f1c560a74 dl_main (/nix/store/pqyiidz5mi73wv5f91d48s9plcqyj5bz-glibc-2.44-57/lib/ld-linux-x86-64.so.2 + 0x25>
                                                  #1  0x0000745f1c55d630 _dl_sysdep_start (/nix/store/pqyiidz5mi73wv5f91d48s9plcqyj5bz-glibc-2.44-57/lib/ld-linux-x86-64.so>
                                                  #2  0x0000745f1c55eee1 _dl_start (/nix/store/pqyiidz5mi73wv5f91d48s9plcqyj5bz-glibc-2.44-57/lib/ld-linux-x86-64.so.2 + 0x>
                                                  #3  0x0000745f1c55dbe8 _start (/nix/store/pqyiidz5mi73wv5f91d48s9plcqyj5bz-glibc-2.44-57/lib/ld-linux-x86-64.so.2 + 0x22b>
                                                  ELF object binary architecture: AMD x86-64
Oct 20 16:28:30 trueswag systemd[1]: nvidia-powerd.service: Main process exited, code=dumped, status=11/SEGV
Oct 20 16:28:30 trueswag systemd[1]: nvidia-powerd.service: Failed with result 'core-dump'.
Oct 20 16:28:30 trueswag systemd[1]: Failed to start nvidia-powerd service.

~ ❯ nvidia-smi
fish: Job 1, 'nvidia-smi' terminated by signal SIGSEGV (Address boundary error)
```

### Additional context

patchelf 0.19.2

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.11, NixOS, 26.11 (Zokor), 26.11.20261017.09063bd`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - nixpkgs: `/nix/store/fjr02205wq70r3vghhfbfzv5g97nr4ya-source`

### Notify maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/576435
