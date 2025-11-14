From: "BlastboomStrice" <BlastboomStrice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: openjfx-modular-sdk-25+29
Date: Fri, 14 Nov 2025 11:36:04 +0000
Message-ID: <461543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461543
X-GitHub-Login: BlastboomStrice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

I updated to the latest version and rebuilt.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/313195098

### Relevant log output

```console
building the system configuration...
error: Cannot build '/nix/store/pmg5gsz89rn7mxyvisw1z1h7zz2a93b4-openjfx-modular-sdk-25+29.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/dkl339n63i184c32glsbd4n1mc2qgh80-openjfx-modular-sdk-25+29
       Last 25 log lines:
       > [Incubating] Problems report is available at: file:///build/source/build/reports/problems/problems-report.html
       >
       > FAILURE: Build failed with an exception.
       >
       > * Where:
       > Build file '/build/source/build.gradle' line: 3634
       >
       > * What went wrong:
       > Execution failed for task ':media:buildAVPlugin'.
       > > Process 'command 'make'' finished with non-zero exit value 2
       >
       > * Try:
       > > Run with --stacktrace option to get the stack trace.
       > > Run with --info or --debug option to get more log output.
       > > Run with --scan to get full insights.
       > > Get more help at https://help.gradle.org.
       >
       > Deprecated Gradle features were used in this build, making it incompatible with Gradle 9.0.
       >
       > You can use '--warning-mode all' to show the individual deprecation warnings and determine if they come from your own scripts or plugins.
       >
       > For more on this, please refer to https://docs.gradle.org/8.14.3/userguide/command_line_interface.html#sec:command_line_warnings in the Gradle documentation.
       >
       > BUILD FAILED in 7m 56s
       > 43 actionable tasks: 43 executed
       For full logs, run:
         nix log /nix/store/pmg5gsz89rn7mxyvisw1z1h7zz2a93b4-openjfx-modular-sdk-25+29.drv
error: Cannot build '/nix/store/05naifqivzgp708x9ic7vn5lfavyv2ph-pdfsam-basic-5.4.1.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/nn4dms79r4r0bwk16xr9janzpbmimlcb-pdfsam-basic-5.4.1
error: Cannot build '/nix/store/22dw8g12xjvg0xlsbacq3xkiyzghn3qv-system-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/0gx76cj7fww73dnpb31mi96jdza0jqxc-system-path
error: Cannot build '/nix/store/a5r3s6v56nv6lmyfjch1s8njq7lfdcnr-nixos-system-nixos-25.11.20251112.c5ae371.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/1d6nj882fc8ciwarag0bpz01k2kjkfjm-nixos-system-nixos-25.11.20251112.c5ae371
Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths '/home/bs/.config/nixos-config/#nixosConfigurations."nixos".config.system.build.toplevel' --no-link --show-trace' returned non-zero exit status 1.
```

### Additional context

More similar packages are broken here:
https://hydra.nixos.org/eval/1820149?filter=openjfx&compare=1820109&full=#tabs-now-fail

This is a dependency of `pdfsam-basic`, which means it fails if you try to install it.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.57, NixOS, 25.11 (Xantusia), 25.11.20251111.9da7f1c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/cjjpqrp9xy44j5fjh3mygyxy3i7mslj2-source`

### Notify maintainers

This package has no maintainers. If you find it useful, please consider becoming a maintainer! Rip..
I'll tag the pdfsam-basic maintainer cuz their package is affected too: @1000101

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
GitHub: https://github.com/NixOS/nixpkgs/issues/461543
