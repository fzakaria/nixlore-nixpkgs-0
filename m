From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: wget on zfs
Date: Sun, 08 Feb 2026 21:56:07 +0000
Message-ID: <488504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/488504
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05) commit 1e7e40c82cf99e09fa5e052522d61f33beb404f4

### Steps to reproduce

nix build .#google-chrome --impure


### Can Hydra reproduce this build failure?

no, need zfs

### Link to Hydra build job

_No response_

### Relevant log output

```console
❯ nix build .#google-chrome --impure
error: builder for '/nix/store/bshdbndmmq1c43spf0c41q5m0wi5v7n9-wget-1.25.0.drv' failed with exit code 2;
       last 25 log lines:
       > ============================================================================
       > Testsuite summary for wget 1.25.0
       > ============================================================================
       > # TOTAL: 88
       > # PASS:  72
       > # SKIP:  10
       > # XFAIL: 0
       > # FAIL:  6
       > # XPASS: 0
       > # ERROR: 0
       > ============================================================================
       > See tests/test-suite.log for debugging.
       > Some test(s) failed.  Please report this to bug-wget@gnu.org,
       > together with the test-suite.log file (gzipped) and your system
       > information.  Thanks.
       > ============================================================================
       > make[4]: *** [Makefile:2556: test-suite.log] Error 1
       > make[4]: Leaving directory '/build/wget-1.25.0/tests'
       > make[3]: *** [Makefile:2691: check-TESTS] Error 2
       > make[3]: Leaving directory '/build/wget-1.25.0/tests'
       > make[2]: *** [Makefile:2763: check-am] Error 2
       > make[2]: Leaving directory '/build/wget-1.25.0/tests'
       > make[1]: *** [Makefile:2191: check-recursive] Error 1
       > make[1]: Leaving directory '/build/wget-1.25.0'
       > make: *** [Makefile:2490: check] Error 2
       For full logs, run 'nix log /nix/store/bshdbndmmq1c43spf0c41q5m0wi5v7n9-wget-1.25.0.drv'.
error: 1 dependencies of derivation '/nix/store/dmni1sb3bk8i32cyxhgq4vynrqm5hkw0-google-chrome-144.0.7559.132.drv' failed to build
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.9-cachyos, NixOS, 26.05 (Yarara), 26.05.20260207.251b5ca`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.3
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/user/.config/nix/nix.conf:/home/user/.config/kdedefaults/nix/nix.conf:/nix/store/m2v8rrpxs9j5c0bqkd4hjrjnz6rmkfry-plasma-workspace-6.5.5/etc/xdg/nix/nix.conf:/nix/store/iy6ydn582qgi9zqadqlijci1airab53y-kglobalacceld-6.5.5/etc/xdg/nix/nix.conf:/nix/store/v4kjll23g0pwrd5jhgd7j4018scg44v1-baloo-6.22.0/etc/xdg/nix/nix.conf:/home/user/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/user/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/user/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/user/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/user/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/rw4bhi4q5z29yxcqpnv69zfncawv1sa7-lix-2.93.3/share`
 - nixpkgs: `/nix/store/ci5r8q32x2y8zcab0bha5yj7474ysr76-source`



### Notify maintainers


wget @fpletz 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/488504
