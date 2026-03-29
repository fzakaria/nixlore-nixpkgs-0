From: "iopq" <iopq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: tuxclocker
Date: Sun, 29 Mar 2026 08:47:06 +0000
Message-ID: <504637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/504637
X-GitHub-Login: iopq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

Added it to system packages

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output
```console
error: Cannot build '/nix/store/n1432izdhv62qrr0prkhpi2ldr9cc0cg-tuxclocker-nvidia-plugin-1.5.1.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/g6as0lffb6zpnpdw10gw1zaljfjf0p78-tuxclocker-nvidia-plugin-1.5.1
       Last 25 log lines:
       >       |                                  ^~~~~~~~~~~~~~~~~~~~~~
       > [12/16] Compiling C++ object src/plugins/libnvidia.so.p/Utils.cpp.o
       > [13/16] Compiling C++ object src/plugins/libnvidia.so.p/Nvidia.cpp.o
       > ../src/plugins/Nvidia.cpp: In function 'std::vector<TuxClocker::TreeNode<TuxClocker::Device::DeviceNode> > getMemClockWrite(NvidiaGPUData)':
       > ../src/plugins/Nvidia.cpp:156:45: warning: narrowing conversion of '(values._NVCTRLAttributeValidValues::u._NVCTRLAttributeValidValues::<unnamed union>::range._NVCTRLAttributeValidValues::<unnamed union>::<unnamed struct>::min / 2)' from 'int64_t' {aka 'long int'} to 'int' [-Wnarrowing]
       >   156 |         Range<int> range{values.u.range.min / 2, values.u.range.max / 2};
       >       |                          ~~~~~~~~~~~~~~~~~~~^~~
       > ../src/plugins/Nvidia.cpp:156:69: warning: narrowing conversion of '(values._NVCTRLAttributeValidValues::u._NVCTRLAttributeValidValues::<unnamed union>::range._NVCTRLAttributeValidValues::<unnamed union>::<unnamed struct>::max / 2)' from 'int64_t' {aka 'long int'} to 'int' [-Wnarrowing]
       >   156 |         Range<int> range{values.u.range.min / 2, values.u.range.max / 2};
       >       |                                                  ~~~~~~~~~~~~~~~~~~~^~~
       > ../src/plugins/Nvidia.cpp: In function 'std::vector<TuxClocker::TreeNode<TuxClocker::Device::DeviceNode> > getCoreClockWrite(NvidiaGPUData)':
       > ../src/plugins/Nvidia.cpp:231:41: warning: narrowing conversion of 'values._NVCTRLAttributeValidValues::u._NVCTRLAttributeValidValues::<unnamed union>::range._NVCTRLAttributeValidValues::<unnamed union>::<unnamed struct>::min' from 'int64_t' {aka 'long int'} to 'int' [-Wnarrowing]
       >   231 |         Range<int> range{values.u.range.min, values.u.range.max};
       >       |                          ~~~~~~~~~~~~~~~^~~
       > ../src/plugins/Nvidia.cpp:231:61: warning: narrowing conversion of 'values._NVCTRLAttributeValidValues::u._NVCTRLAttributeValidValues::<unnamed union>::range._NVCTRLAttributeValidValues::<unnamed union>::<unnamed struct>::max' from 'int64_t' {aka 'long int'} to 'int' [-Wnarrowing]
       >   231 |         Range<int> range{values.u.range.min, values.u.range.max};
       >       |                                              ~~~~~~~~~~~~~~~^~~
       > ../src/plugins/Nvidia.cpp: In function 'std::vector<TuxClocker::TreeNode<TuxClocker::Device::DeviceNode> > getVoltageOffset(NvidiaGPUData)':
       > ../src/plugins/Nvidia.cpp:780:45: warning: narrowing conversion of '(values._NVCTRLAttributeValidValues::u._NVCTRLAttributeValidValues::<unnamed union>::range._NVCTRLAttributeValidValues::<unnamed union>::<unnamed struct>::min / 1000)' from 'int64_t' {aka 'long int'} to 'int' [-Wnarrowing]
       >   780 |         Range<int> range{values.u.range.min / 1000, values.u.range.max / 1000};
       >       |                          ~~~~~~~~~~~~~~~~~~~^~~~~~
       > ../src/plugins/Nvidia.cpp:780:72: warning: narrowing conversion of '(values._NVCTRLAttributeValidValues::u._NVCTRLAttributeValidValues::<unnamed union>::range._NVCTRLAttributeValidValues::<unnamed union>::<unnamed struct>::max / 1000)' from 'int64_t' {aka 'long int'} to 'int' [-Wnarrowing]
       >   780 |         Range<int> range{values.u.range.min / 1000, values.u.range.max / 1000};
       >       |                                                     ~~~~~~~~~~~~~~~~~~~^~~~~~
       > ninja: build stopped: subcommand failed.
       For full logs, run:
         nix log /nix/store/n1432izdhv62qrr0prkhpi2ldr9cc0cg-tuxclocker-nvidia-plugin-1.5.1.drv
error: Cannot build '/nix/store/d2nfp9dx1nv5626w4p0zhh9p8wwl9a57-tuxclocker-plugins-with-unfree-1.5.1.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/rk0y97dzkjx4i619dz7f9qi5qw27rr9p-tuxclocker-plugins-with-unfree-1.5.1
error: Cannot build '/nix/store/6ck79g0dvnpjk9sni5q3hgnaw8mq7hvd-tuxclocker-1.5.1.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/vpb27kmabbwv58jn4i5n167vyjvw9dsz-tuxclocker-1.5.1
error: Cannot build '/nix/store/b1izjf0ywig559kydlp28yx2l9birj6q-system-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/dx8q34c4sbrairh4s4ab587ap5pmz4bn-system-path
error: Cannot build '/nix/store/bmwp6x1sim2vj99wa764alk6bl3rb5fi-nixos-system-laptop-26.05.20260324.46db2e0.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/bgvrg5vd2s8caf1lmgkiaqzh568fwcvv-nixos-system-laptop-26.05.20260324.46db2e0
```
### Additional context

_No response_

### System metadata

[iopq@laptop:/etc/nixos]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.67, NixOS, 26.05 (Yarara), 26.05.20260126.dirty`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/lw69sc696bzfjm7n8kpxvqy47c22w35x-source`

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/504637
