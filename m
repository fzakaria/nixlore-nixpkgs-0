From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: stdenv on riscv64-linux
Date: Wed, 12 Nov 2025 01:21:50 +0000
Message-ID: <460825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/460825
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

Build stdenv

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output

```console
error: Cannot build '/nix/store/rdqp19w8blii1jrkwjq8hk9wcla2jpkd-bootstrap-tools.drv'.
       Reason: builder failed with exit code 139.
       Output paths:
         /nix/store/kg61gdq4svvph0c4pcsf867r8nkbiqs7-bootstrap-tools
       Last 25 log lines:
       > patching /nix/store/kg61gdq4svvph0c4pcsf867r8nkbiqs7-bootstrap-tools/bin/g++
       > patching /nix/store/kg61gdq4svvph0c4pcsf867r8nkbiqs7-bootstrap-tools/bin/gawk
       > patching /nix/store/kg61gdq4svvph0c4pcsf867r8nkbiqs7-bootstrap-tools/bin/gcc
       > patching /nix/store/kg61gdq4svvph0c4pcsf867r8nkbiqs7-bootstrap-tools/bin/grep
       > patching /nix/store/kg61gdq4svvph0c4pcsf867r8nkbiqs7-bootstrap-tools/bin/gzip
       > patching /nix/store/kg61gdq4svvph0c4pcsf867r8nkbiqs7-bootstrap-tools/bin/ld
       > patching /nix/store/kg61gdq4svvph0c4pcsf867r8nkbiqs7-bootstrap-tools/bin/make
       > patching /nix/store/kg61gdq4svvph0c4pcsf867r8nkbiqs7-bootstrap-tools/bin/nm
       > patching /nix/store/kg61gdq4svvph0c4pcsf867r8nkbiqs7-bootstrap-tools/bin/objdump
       > patching /nix/store/kg61gdq4svvph0c4pcsf867r8nkbiqs7-bootstrap-tools/bin/patch
       > patching /nix/store/kg61gdq4svvph0c4pcsf867r8nkbiqs7-bootstrap-tools/bin/patchelf
       > patching /nix/store/kg61gdq4svvph0c4pcsf867r8nkbiqs7-bootstrap-tools/bin/ranlib
       > patching /nix/store/kg61gdq4svvph0c4pcsf867r8nkbiqs7-bootstrap-tools/bin/readelf
       > patching /nix/store/kg61gdq4svvph0c4pcsf867r8nkbiqs7-bootstrap-tools/bin/sdiff
       > patching /nix/store/kg61gdq4svvph0c4pcsf867r8nkbiqs7-bootstrap-tools/bin/sed
       > patching /nix/store/kg61gdq4svvph0c4pcsf867r8nkbiqs7-bootstrap-tools/bin/strip
       > patching /nix/store/kg61gdq4svvph0c4pcsf867r8nkbiqs7-bootstrap-tools/bin/tar
       > patching /nix/store/kg61gdq4svvph0c4pcsf867r8nkbiqs7-bootstrap-tools/bin/xargs
       > patching /nix/store/kg61gdq4svvph0c4pcsf867r8nkbiqs7-bootstrap-tools/libexec/gcc/riscv64-unknown-linux-gnu/13.2.0/cc1
       > patching /nix/store/kg61gdq4svvph0c4pcsf867r8nkbiqs7-bootstrap-tools/libexec/gcc/riscv64-unknown-linux-gnu/13.2.0/cc1plus
       > patching /nix/store/kg61gdq4svvph0c4pcsf867r8nkbiqs7-bootstrap-tools/libexec/gcc/riscv64-unknown-linux-gnu/13.2.0/collect2
       > patching /nix/store/kg61gdq4svvph0c4pcsf867r8nkbiqs7-bootstrap-tools/libexec/gcc/riscv64-unknown-linux-gnu/13.2.0/g++-mapper-server
       > patching /nix/store/kg61gdq4svvph0c4pcsf867r8nkbiqs7-bootstrap-tools/libexec/gcc/riscv64-unknown-linux-gnu/13.2.0/lto-wrapper
       > patching /nix/store/kg61gdq4svvph0c4pcsf867r8nkbiqs7-bootstrap-tools/lib/libpcre2-16.so.0.11.2
       > Segmentation fault
       For full logs, run:
         nix log /nix/store/rdqp19w8blii1jrkwjq8hk9wcla2jpkd-bootstrap-tools.drv
error: Cannot build '/nix/store/i0c5mdv51n7pnh8pj8b9p5i26yhm19jn-stdenv-linux.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/4iqc5wqshvwnrj0a0jbp8y0xai26y8hb-stdenv-linu
```

### Additional context

Happens on an ESWIN EIC770X running Ubuntu, the issue is partially fixed if I replace `bootstrapTools` with a newer build. It has been a little over a year since we did it last. See #275848 for reference.

### System metadata

*not buildable on riscv64-linux quite yet.*

### Notify maintainers

@fgaz @NixOS/stdenv 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/460825
