From: "betmut" <betmut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: linuxPackages_xanmod
Date: Fri, 23 Oct 2026 08:52:49 +0000
Message-ID: <577721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/577721
X-GitHub-Login: betmut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

1. Update the `nixpkgs` flake input, which tracks the `nixos-unstable` branch, to the latest commit (02c087f).
2. Configure the XanMod kernel and load the `wl` and `kvm-intel `kernel modules:
```
boot.kernelPackages = pkgs.linuxPackages_xanmod;
boot.kernelModules = [ "wl" "kvm-intel" ];
```
3.Rebuild the system:
```
nixos-rebuild switch --flake .#<hostname>
```
4. The build fails for `6.18.57-xanmod1` because `kernel/net/wireless/wl.ko.cer` cannot be found.

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output
```console
$sudo nixos-rebuild switch --flake .#erdos

linux-xanmod>structuredAttrs is enabled
linux-xanmod>created 84 symlinks in user environment
linux-xanmod>structuredAttrs is enabled
linux-xanmod>kernel version is 6.18.57-xanmod1
linux-xanmod> cat: kernel/net/wireless/wl.ko.cer: No such file or directory
error: builder for '/nix/store/cx8abxg3ny0ldhkc57q0d3yi0slwcy5c-linux-xanmod-6.18.57-modules.drv' failed with exit code 123;
       last 5 log lines:
       > structuredAttrs is enabled
       > created 84 symlinks in user environment
       > structuredAttrs is enabled
       > kernel version is 6.18.57-xanmod1
       > cat: kernel/net/wireless/wl.ko.cer: No such file or directory
       For full logs, run:
            nix log /nix/store/cx8abxg3ny0ldhkc57q0d3yi0slwcy5c-linux-xanmod-6.18.57-modules.drv
error: 1 dependencies of derivation '/nix/store/yfij15bwb8nxpcv82k3h850blmwycflv-linux-xanmod-6.18.57-modules-shrunk.drv' failed to build
error: 1 dependencies of derivation '/nix/store/grka0j1nbi1cckmidl6r1k13gc6naqc5-nixos-system-erdos-26.11.20261020.02c087f.drv' failed to build
Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths '.#nixosConfigurations."erdos".config.system.build.toplevel' --no-link' returned non-zero exit status 1.
```
### Additional context

_No response_

### System metadata

fetching path input 'path:/nix/store/2g1ydkkflg5kl8hb1f8js0s0p9v4gl53-source'
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.56-xanmod1, NixOS, 26.11 (Zokor), 26.11.20261015.fe13242`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.4
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/mathewelhans/.config/nix/nix.conf:/nix/store/rqh8zdwy0k3z3x6c3hkb8nc8h9j3727b-stylix-kde-config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/mathewelhans/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/mathewelhans/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/mathewelhans/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/kifn6scbsbsa88p44mf49hxx3mkrd38x-lix-2.95.4/share`
 - nixpkgs: `/nix/store/2g1ydkkflg5kl8hb1f8js0s0p9v4gl53-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/577721
