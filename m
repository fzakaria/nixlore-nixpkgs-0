From: "highghlow" <highghlow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pipewire: depends on systemd even when enableSystemd is false
Date: Tue, 04 Aug 2026 09:18:23 +0000
Message-ID: <549074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/549074
X-GitHub-Login: highghlow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Pipewire still tries to find the systemd library when `enableSystemd` is off. This causes a build failure if systemd was replaced by `libudev-zero`

### Steps to reproduce

Checkout nixpkgs `b455229d57b40a222933eb75263421023822cf6b`

Use the following wrapper to build `pipewire`, while replacing `systemd` with `libudev-zero`:
```
let
  nixpkgs = import ./. {
    system = "x86_64-linux";
    overlays = [
      (final: prev: {
        systemdSupport = false;
        enableSystemd = false;
        withSystemd = false;
        useSystemd = false;
        withLogind = false;
        udevCheckHook = prev.udevCheckHook.override (p: {
          systemdMinimal =
            prev.stdenv.mkDerivation {
              meta.platforms = [];
            };
        });
        libgudev = prev.libgudev.overrideAttrs (p: {
          doCheck = false;
        });

        systemd = prev.libudev-zero;
        systemdLibs = prev.libudev-zero;
        systemdMinimal = prev.libudev-zero;
      })
    ];
  };
in
  nixpkgs.pipewire
```

Watch pipewire fail to build (log is attached: [pipewire-fail.txt](https://github.com/user-attachments/files/30696426/pipewire-fail.txt))

### Expected behaviour

Pipewire should not depend on `libsystemd.so` being present in the `udev` package when building with `enableSystemd = false`

### Screenshots

_No response_

### Relevant log output

```console
Full log attached above. Here is a snippet
> Configuring sink-matrix-spatialiser.conf using configuration
> Configuring source-rnnoise.conf using configuration
> Configuring sink-upmix-5.1-filter.conf using configuration
> Dependency systemd skipped: feature systemd-system-service disabled
> Run-time dependency systemd found: NO (tried pkgconfig)
>
> src/daemon/systemd/user/meson.build:1:10: ERROR: Dependency "systemd" not found, tried pkgconfig
>
> A full log can be found at /build/source/build/meson-logs/meson-log.txt
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.36, NixOS, 26.11 (Zokor), 26.11.20260626.e73de5b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/kfs4nfy1705ksbn0gv15ls921cc90h2z-source` (note that I was building from a checked out version of nixpkgs, not the one listed here)

### Notify maintainers

@k900 @qweered @alyssais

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
GitHub: https://github.com/NixOS/nixpkgs/issues/549074
