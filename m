From: "vacy" <vacy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/snapraid: snapraid-sync service fails due to missing addr2line command
Date: Mon, 07 Dec 2026 09:19:32 +0000
Message-ID: <598668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/598668
X-GitHub-Login: vacy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Describe the bug

snapraid-sync.service gave me addr2line command not found

### Steps to reproduce

systemctl restart snapraid-sync

### Expected behaviour

finish successfully

### Screenshots

_No response_

### Relevant log output

```console
snapraid-sync.service: Scheduled restart job, restart counter is at 2.
Starting Synchronize the state of the SnapRAID array...
Loading state from /disks/0ssd/snapraid.content...
Stacktrace of snapraid v15.2, linux, gcc 16.2.0, 64-bit, PATH_MAX=4096
[bt] 01: /nix/store/ml75ynjgaz4wkv6l7saa23zf7lh2lkjl-snapraid-15.2/bin/snapraid(fs_allocate+0x1fa) [0x5f677532633a]
sh: line 1: addr2line: command not found
exit:127
[bt] 02: /nix/store/ml75ynjgaz4wkv6l7saa23zf7lh2lkjl-snapraid-15.2/bin/snapraid(state_read+0x1977) [0x5f6775330917]
sh: line 1: addr2line: command not found
exit:127
[bt] 03: /nix/store/ml75ynjgaz4wkv6l7saa23zf7lh2lkjl-snapraid-15.2/bin/snapraid(snapraid_main+0x1b25) [0x5f67753176d5]
sh: line 1: addr2line: command not found
exit:127
[bt] 04: /nix/store/754mnxiiif3q5jm5qvczm0a0d50bp9zf-glibc-2.44-57/lib/libc.so.6(+0x2b391) [0x7c1312c2b391]
sh: line 1: addr2line: command not found
exit:127
[bt] 05: /nix/store/754mnxiiif3q5jm5qvczm0a0d50bp9zf-glibc-2.44-57/lib/libc.so.6(__libc_start_main+0x88) [0x7c1312c2b4a8]
sh: line 1: addr2line: command not found
exit:127
[bt] 06: /nix/store/ml75ynjgaz4wkv6l7saa23zf7lh2lkjl-snapraid-15.2/bin/snapraid(_start+0x25) [0x5f67752d30c5]
sh: line 1: addr2line: command not found
exit:127
Please report this error to the SnapRAID Issues:
https://github.com/amadvance/snapraid/issues
Process 375999 (snapraid) of user 0 dumped core.

Module libgcc_s.so.1 without build-id.
Module snapraid without build-id.
Stack trace of thread 375999:
#0  0x00007c1312ca18ac __pthread_kill_implementation (libc.so.6 + 0xa18ac)
#1  0x00007c1312c428be raise (libc.so.6 + 0x428be)
#2  0x00007c1312c2943f abort (libc.so.6 + 0x2943f)
#3  0x00005f677536cf10 os_abort (snapraid + 0xb7f10)
#4  0x00005f677532633a fs_allocate (snapraid + 0x7133a)
#5  0x00005f6775330917 state_read (snapraid + 0x7b917)
#6  0x00005f67753176d5 snapraid_main (snapraid + 0x626d5)
#7  0x00007c1312c2b391 __libc_start_call_main (libc.so.6 + 0x2b391)
#8  0x00007c1312c2b4a8 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x2b4a8)
#9  0x00005f67752d30c5 _start (snapraid + 0x1e0c5)
ELF object binary architecture: AMD x86-64

snapraid-sync.service: Control process exited, code=dumped, status=6/ABRT
snapraid-sync.service: Failed with result 'core-dump'.
Failed to start Synchronize the state of the SnapRAID array.
snapraid-sync.service: Consumed 1.901s CPU time over 5.870s wall clock time, 733.4M memory peak, 45.7M read from disk.
```

### Additional context

running nixos 26.05, but snapraid from unstable.

I've been able to workaround with a new service config:
```
  systemd.services.snapraid-sync.confinement.packages = [ pkgs.gcc ];
```

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.66, NixOS, 26.05 (Yarara), 26.05.20261205.3c1b4ae`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - nixpkgs: `/nix/store/1dmnilpl6grwwi8yq449npcpylqpf0jr-source`

### Notify maintainers

@makefu 

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/598668
