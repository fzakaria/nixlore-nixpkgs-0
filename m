From: "Nivalux" <Nivalux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: openblas
Date: Tue, 23 Jun 2026 17:14:27 +0000
Message-ID: <534670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/534670
X-GitHub-Login: Nivalux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Steps to reproduce

Update to the latest version of nixpkgs-26.05 (of today) and rebuild the system (with pipewire enabled).
It builds `openblas-0.3.33-i686-linux`, which is the 32bit version, which seems not to be cached or build in hydra, if I saw correctly.

For context:
I daily update the nixpkgs-26.05 branch and today it seems there where big changes, since it downloaded 2000+ packages and build some on my machine.
It also build openblas, for the first time on my machine. (It has never built that before on my system)

The build does not "fail" per se, but the test does not finish running, even after 1h20m.
It does report 100% CPU usage for 1 core for the entire time.

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
openblas>  1/30 Test  #1: openblas_utest ...................   Passed    0.04 sec
openblas>  2/30 Test  #2: openblas_utest_ext ...............   Passed    0.04 sec
openblas>  3/30 Test  #3: sblas1 ...........................   Passed    0.04 sec
openblas>  4/30 Test  #6: dblas1 ...........................   Passed    0.03 sec
openblas>  5/30 Test  #9: cblas1 ...........................   Passed    0.03 sec
openblas>  6/30 Test #13: zblas1 ...........................   Passed    0.03 sec
openblas>  7/30 Test #17: xscblat1 .........................   Passed    0.02 sec
openblas>  8/30 Test #20: xdcblat1 .........................   Passed    0.01 sec
openblas>       Start 25: xccblat3
openblas>       Start 26: xccblat3_3m
openblas>       Start 27: xzcblat1
openblas>       Start 28: xzcblat2
openblas>       Start 29: xzcblat3
openblas>       Start 30: xzcblat3_3m
openblas>  9/30 Test #23: xccblat1 .........................   Passed    0.01 sec
openblas> 10/30 Test #27: xzcblat1 .........................   Passed    0.00 sec
openblas> 11/30 Test #26: xccblat3_3m ......................   Passed    0.05 sec
openblas> 12/30 Test #25: xccblat3 .........................   Passed    0.06 sec
openblas> 13/30 Test #12: cblas3_3m ........................   Passed    0.11 sec
openblas> 14/30 Test  #8: dblas3 ...........................   Passed    0.11 sec
openblas> 15/30 Test  #5: sblas3 ...........................   Passed    0.21 sec
openblas> 16/30 Test #16: zblas3_3m ........................   Passed    0.27 sec
openblas> 17/30 Test #30: xzcblat3_3m ......................   Passed    0.35 sec
openblas> 18/30 Test #11: cblas3 ...........................   Passed   16.20 sec
openblas> 19/30 Test #19: xscblat3 .........................   Passed   23.87 sec
openblas> 20/30 Test #22: xdcblat3 .........................   Passed   33.68 sec
openblas> 21/30 Test #29: xzcblat3 .........................   Passed   51.95 sec
openblas> 22/30 Test  #4: sblas2 ...........................   Passed  147.00 sec
openblas> 23/30 Test  #7: dblas2 ...........................   Passed  154.31 sec
openblas> 24/30 Test #10: cblas2 ...........................   Passed  156.24 sec
openblas> 25/30 Test #14: zblas2 ...........................   Passed  162.04 sec
openblas> 26/30 Test #18: xscblat2 .........................   Passed  217.45 sec
openblas> 27/30 Test #21: xdcblat2 .........................   Passed  225.19 sec
openblas> 28/30 Test #24: xccblat2 .........................   Passed  230.12 sec
openblas> 29/30 Test #28: xzcblat2 .........................   Passed  230.21 sec
┏━ Dependency Graph:
┃       ┌─ ✔ etc-nix-registry.json
┃       ├─ ✔ user-environment
┃       │        ┌─ ⏸ python3-3.13.13-env-i686-linux waiting for 1 ⏵ 3 ⏸
┃       │     ┌─ ⏸ ffado-2.4.9-i686-linux
┃       │     │  ┌─ ⏸ python3.13-pybind11-3.0.4-i686-linux waiting for 1 ⏵ 4 ⏸
┃       │     ├─ ⏸ libcamera-0.7.0-i686-linux
┃       │     │                 ┌─ ⏸ site.cfg-i686-linux waiting for 1 ⏵ 1 ⏸
┃       │     │                 ├─ ⏸ blas-3-i686-linux waiting for 1 ⏵
┃       │     │                 │  ┌─ ⏵ openblas-0.3.33-i686-linux ⏱ 1h21m42s
┃       │     │                 ├─ ⏸ lapack-3-i686-linux
┃       │     │              ┌─ ⏸ python3.13-numpy-2.4.4-i686-linux
┃       │     │           ┌─ ⏸ python3.13-pandas-2.3.3-i686-linux
┃       │     │        ┌─ ⏸ python3.13-pyfakefs-6.0.0-i686-linux
┃       │     │     ┌─ ⏸ python3.13-distutils-80.10.1-i686-linux
┃       │     │  ┌─ ⏸ scons-4.10.1-i686-linux
┃       │     ├─ ⏸ roc-toolkit-0.4.0-i686-linux
┃       │  ┌─ ⏸ pipewire-1.6.5-i686-linux
┃       ├─ ⏸ etc-alsa-conf.d-49-pipewire-modules.conf
```
### Additional context

https://github.com/user-attachments/assets/da6f3313-4ec2-43c4-83f1-644d592571e7

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.12, NixOS, 26.05 (Yarara), 26.05.20260611.a037402`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/zx3v86x9xyh8jvac5zg6px9gkg9v0igq-source`

### Notify maintainers

@ttuegel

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
GitHub: https://github.com/NixOS/nixpkgs/issues/534670
