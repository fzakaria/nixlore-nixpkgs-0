From: "karstx" <karstx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.cynthion: FPGA bitstreams differ between x86_64-linux and aarch64-darwin
Date: Tue, 03 Nov 2026 21:21:08 +0000
Message-ID: <582829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/582829
X-GitHub-Login: karstx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

`python3Packages.cynthion` builds FPGA bitstreams for the Cynthion's ECP5 in `postInstall`. They target the same FPGA no matter which host builds them, so unlike host binaries they should ideally be identical on every platform. They aren't: all 36 bitstreams differ between x86_64-linux and aarch64-darwin.

Because of this, `python313Packages.cynthion` currently fails to build on aarch64-darwin: the r1.0 analyzer bitstream misses its 120 MHz timing target at 117.63 MHz ([Hydra build 351755091](https://hydra.nixos.org/build/351755091)).

There are two causes:

- [ ] **luna-usb `id()` names.** luna-usb named duplicate submodules after Python's `id()`, so the netlist differs between platforms and Python versions. Reported in [greatscottgadgets/luna#306](https://github.com/greatscottgadgets/luna/issues/306) and fixed by [greatscottgadgets/luna#307](https://github.com/greatscottgadgets/luna/pull/307) (merged, not yet released).
- [ ] **nextpnr placement.** With the luna fix applied, the netlist is the same, but nextpnr still places the design differently per platform because its placement depends on FMA contraction, the system libm and the C++ standard library. Reported in [YosysHQ/nextpnr#1887](https://github.com/YosysHQ/nextpnr/issues/1887). The analyzer gateware has little timing margin, so with the luna fix applied, the aarch64-darwin build fails timing while x86_64-linux passes.

### Steps to reproduce

* Fetch Hydra's outputs for both platforms from the binary cache and hash the bitstreams. Both come from the same evaluation: [349212376](https://hydra.nixos.org/build/349212376) (x86_64-linux) and [349212380](https://hydra.nixos.org/build/349212380) (aarch64-darwin).
   ```
   for sys in x86_64-linux aarch64-darwin; do
     nix-build '<nixpkgs>' -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/4188bc73038d3717792f4989834d6dc41a561efc.tar.gz \
       -A python3Packages.cynthion --argstr system $sys --max-jobs 0 -o result-$sys
     (cd result-$sys/lib/python*/site-packages/cynthion/assets && find . -name '*.bit' | sort | xargs sha256sum) > $sys.sums
   done
   diff x86_64-linux.sums aarch64-darwin.sums
   ```
   All 36 hashes differ. Or, without evaluating nixpkgs, realise the two store paths directly:
   ```
   nix-store -r /nix/store/0s2r080dvg3psilchx4aq85x712mg4ny-python3.14-cynthion-0.2.5   # x86_64-linux
   nix-store -r /nix/store/j1p7yzhl1qnm074p99ivnzcs78ljg0zj-python3.14-cynthion-0.2.5   # aarch64-darwin
   ```
OR

* On both platforms, build with the luna fix applied, using the reproducer below:
   ```
   nix-build luna-fix.nix -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/4188bc73038d3717792f4989834d6dc41a561efc.tar.gz
   ```
   x86_64-linux succeeds. aarch64-darwin fails timing for the r0.6 analyzer.

### Minimal reproducer

`luna-fix.nix` applies the luna fix on top of whichever nixpkgs `<nixpkgs>` points to.
```nix
let
  pkgs = import <nixpkgs> {
    overlays = [
      (final: prev: {
        pythonPackagesExtensions = prev.pythonPackagesExtensions ++ [
          (pyfinal: pyprev: {
            luna-usb = pyprev.luna-usb.overridePythonAttrs {
              patches = [
                (final.fetchpatch {
                  name = "deterministic-submodule-names.patch";
                  url = "https://github.com/greatscottgadgets/luna/commit/2a0bf609a76a4f56cd7251944b4c004d840c4a23.patch";
                  hash = "sha256-zIf43yKBSZzEWM3wQJoBaQERcKhEh9ZWMgjDtT6U/LI=";
                })
              ];
            };
          })
        ];
      })
    ];
  };
in
pkgs.python3Packages.cynthion
```
### Expected behaviour

The bitstreams are identical on every build platform, so the build either passes timing everywhere or fails everywhere.

### Relevant log output
```
ERROR: Max frequency for clock          '$glbnet$adv.clk': 119.05 MHz (FAIL at 120.00 MHz)
build-gateware:CynthionPlatformRev0D6/analyzer failed with exit code 1
```
### Additional context

Building nextpnr so that its floating-point results match on both platforms (same libm and C++ standard library, no FMA contraction), with the luna fix applied, makes all 36 bitstreams identical on x86_64-linux and aarch64-darwin, and all of them pass timing.

This report was prepared with the help of an LLM-based assistant (Claude Code); I reviewed and verified its contents.

### System metadata

x86_64-linux:
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.57, NixOS, 26.05 (Yarara), 26.05.20261026.718f670`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.3`
 - nixpkgs: `/nix/store/z40fynbhnw0d06q05mw2mznn49h1y9pk-source`
```
aarch64-darwin:
```
 - system: `"aarch64-darwin"`
 - host os: `Darwin 27.0.0, macOS 27.0.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.35.3`
 - nixpkgs: `/nix/store/z40fynbhnw0d06q05mw2mznn49h1y9pk-source`
```
### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/582829
