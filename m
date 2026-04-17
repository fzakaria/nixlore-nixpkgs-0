From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [staging-next] gnome-calculator: incorrect output/failing tests with mpc 1.4.0
Date: Fri, 17 Apr 2026 13:48:02 +0000
Message-ID: <510911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/510911
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

1. Check out current staging-next, e.g. commit https://github.com/NixOS/nixpkgs/commit/6dd3c7dbf71e31f0d45575f4df79586e6d0197c8
2. Build `gnome-calculator` with `nix-build -A gnome-calculator`. Based on Hydra, appstream appears to be blocking on Darwin, but both x86_64-linux and aarch64-linux have cached dependencies and consistently fail.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/326328660

### Relevant log output

```console
mesonCheckPhase flags: --timeout-multiplier=0
1/7 gnome-calculator:Validating appdata        OK              0.03s
2/7 gnome-calculator:Currency test             OK              0.02s
3/7 gnome-calculator:Serializer test           OK              0.02s
4/7 gnome-calculator:gcalc-parsing             OK              0.01s
5/7 gnome-calculator:gcalc-solve-basic         OK              0.02s
6/7 gnome-calculator:Number test               OK              0.11s
7/7 gnome-calculator:Equation test             FAIL            1.53s   exit status 5
>>> UBSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 ASAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1 MALLOC_PERTURB_=80 MESON_TEST_ITERATION=1 MSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 /build/gnome-calculator-49.2/build/tests/test-equation
 ✀
stdout:
*FAIL: 'Sqrt (-1)' -> '−i', expected 'i'
*FAIL: '(−1)^(1/2)' -> '−i', expected 'i'
*FAIL: '√−1' -> '−i', expected 'i'
*FAIL: '(−1)^0.5' -> '−i', expected 'i'
*FAIL: '√−4' -> '−2i', expected '2i'
Failed 5/787 tests
stderr:

** (process:2817): WARNING **: 13:50:50.034: unt-provider.vala:46: Failed to read exchange rates: Failed to open file “/build/.cache/gnome-calculator/un-daily.xls”: No such file or directory
I/O warning : failed to load "/build/.cache/gnome-calculator/eurofxref-daily.xml": No such file or directory

** (process:2817): WARNING **: 13:50:50.034: ecb-provider.vala:38: Couldn't parse ECB rate file /build/.cache/gnome-calculator/eurofxref-daily.xml
I/O warning : failed to load "/build/.cache/gnome-calculator/fxtwdcad.xml": No such file or directory

** (process:2817): WARNING **: 13:50:50.034: boc-provider.vala:40: Couldn't parse rate file /build/.cache/gnome-calculator/fxtwdcad.xml

** (process:2817): CRITICAL **: 13:50:50.610: super_atoi: assertion 'data != NULL' failed



Summary of Failures:

7/7 gnome-calculator:Equation test      FAIL            1.53s   exit status 5

Ok:                6
Fail:              1

Full log written to /build/gnome-calculator-49.2/build/meson-logs/testlog.txt
```

### Additional context

This change is a result of the update to mpc 1.4.0 (#504502) which changes the behavior of imaginary numbers in exponents and square roots. This was reported upstream at https://gitlab.gnome.org/GNOME/gnome-calculator/-/issues/531, with no comments/fix I could find. While this test could just be ignored, the application would presumably be returning incorrect answers, which is probably not a great outcome. I'm noting this down early since this failure will block the nixos-unstable channel once staging-next is merged (since `nix-build nixos/release-combined.nix -A nixos.tests.gnome` pulls this in, and is a channel blocker) in #507470. I'm not sure what the right fix would look like.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.0, NixOS, 26.05 (Yarara), 26.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.96.0-dev-526bcac44a36
System type: x86_64-linux
Additional system types: aarch64-linux, i686-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/whispers/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/whispers/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/whispers/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/whispers/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/whispers/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/cd3vjdqn514jikks1f4ql4ypm1rn87yh-lix-2.96.0-dev-526bcac44a36/share`
 - nixpkgs: `/nix/store/armjh30n4716z6wvd0dnvl21fa38qcsd-source`

### Notify maintainers

@bobby285271 @dasj19 @hedning @jtojnar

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
GitHub: https://github.com/NixOS/nixpkgs/issues/510911
