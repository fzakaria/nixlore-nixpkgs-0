From: "elicbarbieri" <elicbarbieri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: stress-ng: walk-flush is enabled & benchmarks are non-representative of real performance
Date: Mon, 06 Oct 2025 20:56:47 +0000
Message-ID: <449253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449253
X-GitHub-Login: elicbarbieri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Stress-ng in nixpkgs has the walk-flush --vm-method enabled which makes memory tests between the hosts useless.  stress-ng uses --vm-method all by default, which cycles thorugh each test sequentially.  If I run a 30 second timeout benchmark, it never gets to the walk-flush benchmark, so I see correct numbers for my bogo ops/second. However, anything from 1-5 minutes is 10x slower than identical benchmarks on Ubuntu.  This makes this hard to detect.





### Steps to reproduce

Both of these were run back to back on the same system.  

```
--- Ubuntu 24.04 apt install stress-ng ---

elicb@elicb-ubuntu:~$ stress-ng --cpu 4 --io 2 --vm 2 --vm-bytes 1G --timeout 300s --metrics-brief
stress-ng: info:  [116092] setting to a 5 mins, 0 secs run per stressor
stress-ng: info:  [116092] dispatching hogs: 4 cpu, 2 io, 2 vm
stress-ng: info:  [116104] io: this is a legacy I/O sync stressor, consider using iomix instead
stress-ng: metrc: [116092] stressor       bogo ops real time  usr time  sys time   bogo ops/s     bogo ops/s
stress-ng: metrc: [116092]                           (secs)    (secs)    (secs)   (real time) (usr+sys time)
stress-ng: metrc: [116092] cpu             2672469    300.00   1198.63      0.64      8908.21        2228.40
stress-ng: metrc: [116092] io                50113    300.01      0.66      7.21       167.04        6372.70
stress-ng: metrc: [116092] vm             79568127    300.07    470.77    125.93    265163.04      133346.50
stress-ng: info:  [116092] skipped: 0
stress-ng: info:  [116092] passed: 8: cpu (4) io (2) vm (2)
stress-ng: info:  [116092] failed: 0
stress-ng: info:  [116092] metrics untrustworthy: 0
stress-ng: info:  [116092] successful run completed in 5 mins, 0.15 secs

--- nix-shell -p stress-ng results ---

[nix-shell:~]$ stress-ng --cpu 4 --io 2 --vm 2 --vm-bytes 1G --timeout 300s --metrics-brief
stress-ng: info:  [182762] setting to a 5 mins run per stressor
stress-ng: info:  [182762] dispatching hogs: 4 cpu, 2 io, 2 vm
stress-ng: info:  [182767] io: this is a legacy I/O sync stressor, consider using iomix instead
stress-ng: info:  [182769] vm: using 512M per stressor instance (total 1G of 80.80G available memory)
stress-ng: metrc: [182762] stressor       bogo ops real time  usr time  sys time   bogo ops/s     bogo ops/s
stress-ng: metrc: [182762]                           (secs)    (secs)    (secs)   (real time) (usr+sys time)
stress-ng: metrc: [182762] cpu             2799469    300.00   1199.37      0.11      9331.55        2333.92
stress-ng: metrc: [182762] io                52234    300.01      0.61      7.15       174.11        6726.88
stress-ng: metrc: [182762] vm              5971912    300.02    590.76      8.86     19905.37        9959.51
stress-ng: info:  [182762] skipped: 0
stress-ng: info:  [182762] passed: 8: cpu (4) io (2) vm (2)
stress-ng: info:  [182762] failed: 0
stress-ng: info:  [182762] metrics untrustworthy: 0
stress-ng: info:  [182762] successful run completed in 5 mins



--- Ubuntu stress-ng --vm-methods ---
elicb@elicb-ubuntu:~$ stress-ng --vm-method list
vm-method must be one of: all cache-lines cache-stripe checkerboard flip fwdrev galpat-0 galpat-1 gray grayflip rowhammer incdec inc-nybble lfsr32 rand-set rand-sum read64 ror swap move-inv modulo-x mscan wrrd128nt prime-0 prime-1 prime-gray-0 prime-gray-1 prime-incdec walk-0d walk-1d walk-0a walk-1a write64 write64nt write1024v zero-one


--- nixpkgs-unstable stress-ng --vm-methods ---
[nix-shell:~]$ stress-ng --vm-method list
option vm-method choice 'list' not known, choices are: all cache-lines cache-stripe checkerboard flip fwdrev galpat-0 galpat-1 gray grayflip incdec inc-nybble lfsr32 modulo-x move-inv mscan one-zero prime-0 prime-1 prime-gray-0 prime-gray-1 prime-incdec rand-set rand-sum read64 ror rowhammer swap walk-0a walk-0d walk-1a walk-1d walk-flush write64 write64ds write64nt write1024v wrrd128nt zero-one

```




### Expected behaviour

The default memory stressors should be the same as other major distros to make the default benchmark representative.  Users can override the stress-ng derivation with some configure flags to enable the non-standard stressors & compile from src

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.0-33-generic, Ubuntu, 24.04.3 LTS (Noble Numbat), nobuild`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.29.1`
 - nixpkgs: `/nix/store/lhdwxcz2dysbx800rmpd1gzsapjp65z5-nixpkgs/nixpkgs`

### Notify maintainers

@c0bw3b 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/449253
