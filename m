From: "Korvox" <Korvox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3Packages.psutil
Date: Fri, 13 Nov 2026 00:01:15 +0000
Message-ID: <587434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/587434
X-GitHub-Login: Korvox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

Flake I'm building from: https://codeberg.org/melaniers/banyan/src/branch/main/flake.nix

Of note, has a few security tweaks that I think are doing the same heap scramble as is seen on ARM.

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output

```console
python3.14-psutil> =========================== short test summary info ============================
python3.14-psutil> FAILED tests/test_system.py::TestMiscAPIs::test_heap_info - assert 0 > 0
python3.14-psutil> =================== 1 failed, 31 passed, 1 skipped in 54.67s ===================
error: builder for '/nix/store/6905qdf3n8hyaf1dwb4awvng7l2g9dci-python3.14-psutil-7.2.2.drv' failed with exit code 1;
       last 25 log lines:
       > [gw6] PASSED tests/test_system.py::TestProcessAPIs::test_pid_exists
       > [gw1] PASSED tests/test_system.py::TestProcessIter::test_cache_clear
       > tests/test_system.py::TestMiscAPIs::test_boot_time
       > [gw14] PASSED tests/test_system.py::TestMemoryAPIs::test_swap_memory
       > [gw26] PASSED tests/test_system.py::TestNetAPIs::test_net_if_addrs
       > [gw10] PASSED tests/test_system.py::TestMiscAPIs::test_boot_time
       > [gw11] FAILED tests/test_system.py::TestMiscAPIs::test_heap_info
       > _________________________ TestMiscAPIs.test_heap_info __________________________
       > [gw11] linux -- Python 3.14.10 /nix/store/laas8zyvmjz6287n09m5lzlicsl4rlmf-python3-3.14.10/bin/python3.14
       > tests/test_system.py:270: in test_heap_info
       >     assert m.mmap_used > 0
       > E   assert 0 > 0
       > E    +  where 0 = pheap(heap_used=9870080, mmap_used=0).mmap_used
       > [gw0] PASSED tests/test_system.py::TestProcessIter::test_attrs
       > [gw5] PASSED tests/test_system.py::TestProcessIter::test_pid_presence
       > [gw3] PASSED tests/test_system.py::TestProcessIter::test_emulate_nsp
       > [gw9] PASSED tests/test_system.py::TestProcessAPIs::test_wait_procs_no_timeout
       > [gw8] PASSED tests/test_system.py::TestProcessAPIs::test_wait_procs
       > [gw7] PASSED tests/test_system.py::TestProcessAPIs::test_pid_exists_2
       > [gw19] PASSED tests/test_system.py::TestCpuAPIs::test_cpu_percent
       > [gw22] PASSED tests/test_system.py::TestCpuAPIs::test_per_cpu_percent
       >
       > =========================== short test summary info ============================
       > FAILED tests/test_system.py::TestMiscAPIs::test_heap_info - assert 0 > 0
       > =================== 1 failed, 31 passed, 1 skipped in 54.67s ===================
       For full logs, run:
           nix log /nix/store/6905qdf3n8hyaf1dwb4awvng7l2g9dci-python3.14-psutil-7.2.2.drv
```

### Additional context

test_heap_info is disabled on arm but not x86, but I seem to have found a configuration building for znver4 that also triggers the same issue as why it was disabled on ARM, so it looks like it should be disabled everywhere.

Relevant line in the package: https://github.com/NixOS/nixpkgs/blob/7e718b30ef68f173e3a0504c8dfef889636e9336/pkgs/development/python-modules/psutil/default.nix#L76

The package has no maintainer atm and its a single line change so I could just make the pull request unless I'm missing something obvious.

### System metadata

System type: x86_64-linux
Additional system types: aarch64-linux, i686-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/mel/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/mel/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/mel/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/mel/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/mjp82y5fvp1mxs0kxq2p6l4gjcm6plnc-lix-2.95.2/share`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/l8kkq7bs1z6573zhjmvp3i95va6dckvv-source`

/etc/nixos>                                        

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/587434
