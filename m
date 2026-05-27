From: "ShadowRZ" <ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: composefs
Date: Wed, 27 May 2026 11:45:30 +0000
Message-ID: <524816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/524816
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

Build `github:NixOS/nixpkgs/0c6db2b5d257d845bbee67a38dee43bbca3bd462#composefs`.

### Can Hydra reproduce this build failure?

Hydra is currently rebuilding this package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
composefs> Running phase: checkPhase
composefs> patching script interpreter paths in ../tests/dumpdir ../tests/gendir ../tests/integration.sh ../tests/test-checksums.sh ../tests/test-dump-filtered.sh ../tests/test-lib.sh ../tests/test-random-fuse.sh ../tests/test-should-fail.sh ../tests/test-units.sh
composefs> ../tests/dumpdir: interpreter directive changed from "#!/usr/bin/python3" to "/nix/store/60m4rxhg2fldqaak400c0lry96ijrzqn-python3-3.13.13/bin/python3"
composefs> ../tests/gendir: interpreter directive changed from "#!/usr/bin/python3" to "/nix/store/60m4rxhg2fldqaak400c0lry96ijrzqn-python3-3.13.13/bin/python3"
composefs> ../tests/integration.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/gik3rh1vz2jlgnifb9dh6vc6sxwwz9jj-bash-5.3p9/bin/bash"
composefs> ../tests/test-checksums.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/gik3rh1vz2jlgnifb9dh6vc6sxwwz9jj-bash-5.3p9/bin/bash"
composefs> ../tests/test-dump-filtered.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/gik3rh1vz2jlgnifb9dh6vc6sxwwz9jj-bash-5.3p9/bin/bash"
composefs> ../tests/test-random-fuse.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/gik3rh1vz2jlgnifb9dh6vc6sxwwz9jj-bash-5.3p9/bin/bash"
composefs> ../tests/test-should-fail.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/gik3rh1vz2jlgnifb9dh6vc6sxwwz9jj-bash-5.3p9/bin/bash"
composefs> ../tests/test-units.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/gik3rh1vz2jlgnifb9dh6vc6sxwwz9jj-bash-5.3p9/bin/bash"
composefs> ninja: no work to do.
composefs> mesonCheckPhase flags: --timeout-multiplier=0
composefs> 1/6 composefs:test-lcfs                  OK              0.00s
composefs> 2/6 composefs:check-dump-filtered        OK              0.05s
composefs> 3/6 composefs:check-should-fail          OK              0.05s
composefs> 4/6 composefs:check-units                FAIL            0.09s   exit status 1
composefs> >>> MALLOC_PERTURB_=169 MSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 MESON_TEST_ITERATION=1 ASAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1 UBSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 /build/source/tests/test-units.sh /build/source/build/tests/../tools
composefs>  ✀
composefs> stdout:
composefs> Test options: can_whiteout=y has_fuse=n has_fsck=y has_fsverity=y
composefs> Test test_inline: OK
composefs> Test test_objects: OK
composefs> stderr:
composefs> -rw-r--r-- 1 nixbld nixbld 127 May 27 11:39 /build/lcfs-test.N3uNYv/test_mount_digest.2xdzPr/stderr
composefs> # mount.composefs: Failed to mount composefs /build/lcfs-test.N3uNYv/test_mount_digest.2xdzPr/test.cfs: Operation not permitted
composefs> #
composefs> File '/build/lcfs-test.N3uNYv/test_mount_digest.2xdzPr/stderr' doesn't match regexp 'Permission denied\|No such file or directory'
composefs> 
composefs> 
composefs> 5/6 composefs:check-checksums            OK              3.47s
composefs> 6/6 composefs:check-random-fuse          OK             27.48s
composefs> 
composefs> Summary of Failures:
composefs> 
composefs> 4/6 composefs:check-units         FAIL            0.09s   exit status 1
composefs> 
composefs> Ok:                5
composefs> Fail:              1
composefs> 
composefs> Full log written to /build/source/build/meson-logs/testlog.txt
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.10-xanmod1, NixOS, 26.11 (Zokor), 26.11.20260525.b401e19`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/mzidbayda8s35lccx1c68cnx37dxxx33-source`

### Notify maintainers

@Kiskae 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/524816
