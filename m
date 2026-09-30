From: "ellingtonjp" <ellingtonjp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: recode
Date: Wed, 30 Sep 2026 14:39:22 +0000
Message-ID: <568679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/568679
X-GitHub-Login: ellingtonjp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

On an Apple Silicon Mac:
```
nix build github:NixOS/nixpkgs/8d5d270900d3fc75655ea2d9d248b234f6631439#legacyPackages.aarch64-darwin.recode
```

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/347265569

### Relevant log output

```console
recode> RECODE=../src/recode PYTHONPATH=.:/nix/var/nix/builds/nix-26012-3297540225/recode-3.7.16/tests \
recode>    /nix/store/4l8r0s2r5fna7src82b5fc2hixdvfyw0-python3-3.14.7/bin/python ./pytest  ./t*.py
recode> Charset WINDOWS-874 already exists and is not CP874
recode> ./t21_names.py . (1)
recode> Charset WINDOWS-874 already exists and is not CP874
recode> ./t22_lists.py ECharset WINDOWS-874 already exists and is not CP874
recode> ECharset WINDOWS-874 already exists and is not CP874
recode> ECharset WINDOWS-874 already exists and is not CP874
recode> E (4)
recode> Charset WINDOWS-874 already exists and is not CP874
recode> ./t25_subsets.py E (1)


Later


recode> Summary: 10 FAILED tests, 73 good in 1.34 seconds.
recode> make[2]: *** [Makefile:1802: check-local] Segmentation fault: 11
recode> make[2]: Leaving directory '/nix/var/nix/builds/nix-26012-3297540225/recode-3.7.16/tests'
recode> make[1]: *** [Makefile:1680: check-am] Error 2
recode> make[1]: Leaving directory '/nix/var/nix/builds/nix-26012-3297540225/recode-3.7.16/tests'
recode> make: *** [Makefile:1766: check-recursive] Error 1
error: Cannot build '/nix/store/n54drvg1k59j9n1k80n775n897ab85dy-recode-3.7.16.drv'.
       Reason: builder failed with exit code 2.
```

### Additional context

Builds for recode 3.7.15 succeed but 3.7.16 are failing.

3.7.15 -> 3.7.16 PR merged on 9/23 https://github.com/NixOS/nixpkgs/pull/566343

### System metadata

```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.6.0, macOS 26.6.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/q55nzxqgv4jksdpfa8b5pla6dfqwapz3-source`
 ```

### Notify maintainers

@jcumming 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/568679
