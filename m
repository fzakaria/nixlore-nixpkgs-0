From: "Princemachiavelli" <Princemachiavelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: audit: config and rules fail on Linux kernel >=6.19
Date: Fri, 24 Apr 2026 22:32:48 +0000
Message-ID: <513202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513202
X-GitHub-Login: Princemachiavelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

Non-rule arguments to auditctl fail now:
```
Apr 20 17:36:25 jhoffer-5680-nixos systemd[1]: Starting Load Audit Rules...
Apr 20 17:36:25 jhoffer-5680-nixos auditctl[381709]: There was an error in line 2 of /nix/store/qakkmgc740i4qmv5jwwlpawv66siqndh-audit.rules/audit.rules
Apr 20 17:36:25 jhoffer-5680-nixos auditctl[381709]: No rules
```
audit rules:
```
-D
-b 1024
-f 1
-r 0
-a always,exit -F arch=b64 -S open,openat -F path=/proc/self/mem -k proc_self_mem
-a always,exit -F arch=b64 -S open,openat -F path=/proc/self/mem -F exit=EACCES -k proc_self_mem_fail
-a always,exit -F arch=b64 -S open,openat -F path=/proc/self/mem -F exit=EPERM -k proc_self_mem_fail
-a always,exit -F arch=b32 -S open,openat -F path=/proc/self/mem -k proc_self_mem

-e 1
```
Config works fine on 6.12 but fails on 6.19.

### Steps to reproduce

Enable `security.audit.enable`.
Set `boot.kernelPackages = pkgs.linuxPackages_latest`.
Switch and reboot.

### Expected behaviour

Expect `systemctl status audit-rules-nixos.service` to show successful state.

### Screenshots

_No response_

### Relevant log output
```console
Strace failing message (netlink):

sendto(3<socket:[450477]>, {nlmsg_len=16, nlmsg_type=0x3e8 /* NLMSG_??? */, nlmsg_flags=NLM_F_REQUEST|NLM_F_ACK, nlmsg_seq=1, nlmsg_pid=0}, 16, 0, {sa_family=AF_NETLINK, nl_pid=0, nl_groups=00000000}, 12) = 16
poll([{fd=3<socket:[450477]>, events=POLLIN}], 1, 500) = 1 ([{fd=3, revents=POLLIN}])
recvfrom(3<socket:[450477]>, [{nlmsg_len=36, nlmsg_type=NLMSG_ERROR, nlmsg_flags=NLM_F_CAPPED, nlmsg_seq=1, nlmsg_pid=59930}, {error=0, msg={nlmsg_len=16, nlmsg_type=AUDIT_GET, nlmsg_flags=NLM_F_REQUEST|NLM_F_ACK, nlmsg_seq=1, nlmsg_pid=0}}], 8988, MSG_PEEK|MSG_DONTWAIT, {sa_family=AF_NETLINK, nl_pid=0, nl_groups=00000000}, [12]) = 36
recvfrom(3<socket:[450477]>, [{nlmsg_len=36, nlmsg_type=NLMSG_ERROR, nlmsg_flags=NLM_F_CAPPED, nlmsg_seq=1, nlmsg_pid=59930}, {error=0, msg={nlmsg_len=16, nlmsg_type=AUDIT_GET, nlmsg_flags=NLM_F_REQUEST|NLM_F_ACK, nlmsg_seq=1, nlmsg_pid=0}}], 8988, MSG_DONTWAIT, {sa_family=AF_NETLINK, nl_pid=0, nl_groups=00000000}, [12]) = 36
poll([{fd=3<socket:[450477]>, events=POLLIN}], 1, 100) = 1 ([{fd=3, revents=POLLIN}])
recvfrom(3<socket:[450477]>, [{nlmsg_len=60, nlmsg_type=AUDIT_GET, nlmsg_flags=0, nlmsg_seq=1, nlmsg_pid=0}, "\x00\x00\x00\x00\x01\x00\x00\x00\x01\x00\x00\x00\xd9\x06\x00\x00\x00\x00\x00\x00\x00\x04\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00"...], 8988, MSG_DONTWAIT, {sa_family=AF_NETLINK, nl_pid=0, nl_groups=00000000}, [12]) = 60
--
fstat(4</nix/store/qakkmgc740i4qmv5jwwlpawv66siqndh-audit.rules/audit.rules>, {st_mode=S_IFREG|0444, st_size=394, ...}) = 0
fcntl(4</nix/store/qakkmgc740i4qmv5jwwlpawv66siqndh-audit.rules/audit.rules>, F_GETFL) = 0x8000 (flags O_RDONLY|O_LARGEFILE)
fstat(4</nix/store/qakkmgc740i4qmv5jwwlpawv66siqndh-audit.rules/audit.rules>, {st_mode=S_IFREG|0444, st_size=394, ...}) = 0
mmap(NULL, 394, PROT_READ, MAP_SHARED, 4</nix/store/qakkmgc740i4qmv5jwwlpawv66siqndh-audit.rules/audit.rules>, 0) = 0x7ab4e56ae000
lseek(4</nix/store/qakkmgc740i4qmv5jwwlpawv66siqndh-audit.rules/audit.rules>, 394, SEEK_SET) = 394
sendto(3<socket:[450477]>, {nlmsg_len=16, nlmsg_type=AUDIT_LIST_RULES, nlmsg_flags=NLM_F_REQUEST|NLM_F_ACK, nlmsg_seq=2, nlmsg_pid=0}, 16, 0, {sa_family=AF_NETLINK, nl_pid=0, nl_groups=00000000}, 12) = 16
poll([{fd=3<socket:[450477]>, events=POLLIN}], 1, 500) = 1 ([{fd=3, revents=POLLIN}])
recvfrom(3<socket:[450477]>, [{nlmsg_len=36, nlmsg_type=NLMSG_ERROR, nlmsg_flags=NLM_F_CAPPED, nlmsg_seq=2, nlmsg_pid=59930}, {error=0, msg={nlmsg_len=16, nlmsg_type=AUDIT_LIST_RULES, nlmsg_flags=NLM_F_REQUEST|NLM_F_ACK, nlmsg_seq=2, nlmsg_pid=0}}], 8988, MSG_PEEK|MSG_DONTWAIT, {sa_family=AF_NETLINK, nl_pid=0, nl_groups=00000000}, [12]) = 36
recvfrom(3<socket:[450477]>, [{nlmsg_len=36, nlmsg_type=NLMSG_ERROR, nlmsg_flags=NLM_F_CAPPED, nlmsg_seq=2, nlmsg_pid=59930}, {error=0, msg={nlmsg_len=16, nlmsg_type=AUDIT_LIST_RULES, nlmsg_flags=NLM_F_REQUEST|NLM_F_ACK, nlmsg_seq=2, nlmsg_pid=0}}], 8988, MSG_DONTWAIT, {sa_family=AF_NETLINK, nl_pid=0, nl_groups=00000000}, [12]) = 36
```
### Additional context

I was going to do a quick test of using audit 4.1.4 but I notice we are pin to a strange commit and have been blocking updates (via bot) with comments saying our version is newer, etc. Also changing the audit package causes a mass rebuild.

### System metadata

Linux  6.19, x86_64 - used Nix VM test to reproduce behavior.
Also occurs on Linux 7.0

### Notify maintainers

@LordGrimmauld
---
I noticed you've been closing updates to the audit package made by the ryan-tm bot, just wondering if you know what the underlaying issue is already.

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/513202
