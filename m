From: "StarGate01" <StarGate01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ktexteditor: dbus-broker killed by 0-byte conf file
Date: Wed, 01 Jul 2026 20:40:40 +0000
Message-ID: <537567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/537567
X-GitHub-Login: StarGate01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

After a recent update, my system failed to boot. The root cause is an interaction between two changes that landed in the update window. Recently the issue disappeared again, but I believe that to be pure luck.

1. `nixos/dbus`: switched default D-Bus implementation to `dbus-broker` ([PR #512050](https://github.com/NixOS/nixpkgs/pull/512050), 2026-04-21). `dbus-broker` treats an empty or malformed XML policy file as a fatal error and exits 1. `dbus-daemon` used to non-fatally skip unparseable drop-ins.

2. `kdePackages`: Frameworks 6.26 -> 6.27 ([PR #530976](https://github.com/NixOS/nixpkgs/pull/530976), 2026-06-12). `ktexteditor-6.27.0` produced an empty (0-byte) `share/dbus-1/system.d/org.kde.ktexteditor6.katetextbuffer.conf`. The same file from 6.26.0 was a valid 423-byte XML policy.

`dbus-broker-launch` reads the empty conf file, gets `Invalid XML: no element found`, exits 1, and D-Bus never starts, logind, NetworkManager, Bluetooth, SDDM all fail, machine has to be forced off.
```
dbus-broker-launch[1512]: Invalid XML in …/share/dbus-1/system.d/org.kde.ktexteditor6.katetextbuffer.conf +1: no element found
dbus-broker-launch[1512]: ERROR run @ ../src/launch/main.c +152: Return code 1
dbus-broker-launch[1512]: Exiting due to fatal error: -131
systemd[1]: dbus-broker.service: Failed with result 'exit-code'.
systemd[1]: dbus-broker.service: Start request repeated too quickly.
```
See also https://github.com/bus1/dbus-broker/issues/404 .

My hunch is that this is a race condition at install time, related to ki18n generating `.mo` locale files as a build step that is only triggered by the cmake install target, not the main build target. Under parallel install (`ninja -jN install`), the `Generating mo...` job races against the `Install the project...` job: cmake copies files from the build directory before they have been written, producing 0-byte output. The race cascades to other files sharing the same output directory, which is why the kauth D-Bus conf is probably also affected.

In addition, the `ktexteditor` package build is currently not reproducible, see also #450711 .

`error: derivation '/nix/store/c14wh0snfdxapa76ishyj9kc202gnbh9-ktexteditor-6.27.0.drv' may not be deterministic: output "/nix/store/i2iwdalxlmp45rk903mvams755hzrx7b-ktexteditor-6.27.0" differs`

### Steps to reproduce

Bisected via `nix build --rebuild github:NixOS/nixpkgs/<commit>#kdePackages.ktexteditor`, checked with `ls -l result/share/dbus-1/system.d/org.kde.ktexteditor6.katetextbuffer.conf`:
- Last good: [`95222e758276`](https://github.com/NixOS/nixpkgs/commit/95222e758276) (6.26.0, conf = 423 bytes)
- First bad: [`6c03813f476b`](https://github.com/NixOS/nixpkgs/commit/6c03813f476b) (6.27.0, conf = 0 bytes)
- Latest unstable, good again: [`b5aa0fbd538984f6e3d201be0005b4463d8b09f8`](https://github.com/NixOS/nixpkgs/commit/b5aa0fbd538984f6e3d201be0005b4463d8b09f8) (6.27.0, conf = 423 bytes)

### Expected behaviour

The dbus config fil  always exists and has the correct content.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.0, NixOS, 26.11 (Zokor), 26.11.20260616.567a49d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/pfwrb65dsv8phlsf1m98bvz11cvgb290-source`

### Notify maintainers

@K900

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
GitHub: https://github.com/NixOS/nixpkgs/issues/537567
