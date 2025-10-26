From: "Afillated" <Afillated@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: wayqt (indirect qtgreet)
Date: Sun, 26 Oct 2025 12:31:48 +0000
Message-ID: <455827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/455827
X-GitHub-Login: Afillated
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

`nix-shell -p qtgreet` throws the error


here is my configuration to use it 
```
{ pkgs, inputs, ... }:
{
  services.greetd.enable = true;
  environment.systemPackages = with pkgs; [
    qtgreet
    wlgreet
  ];

  services.greetd.settings = {
    default_session = {
      command = "Hyprland --config /etc/greetd/hyprland-greet.conf";
      # Replace 'wayfire' with your desired wlr-based Wayland compositor
    };
  };
}
```



### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output

```console
❯ nix log /nix/store/1i53x5mymrsw5yz5jrbcbz96vz2xpnp6-wayqt-0.3.0.drv
Running phase: qtPreHook
@nix { "action": "setPhase", "phase": "qtPreHook" }
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/vgs0pq18ynzmh0j3w57if6ibk234a9gv-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/dm1l58bad24mjwgqrbqasjraa6d7zn51-fix-qtwayland-header-path.diff
patching file meson.build
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
mesonConfigurePhase flags: --prefix=/nix/store/6fr13m6xk038fry4z46v858ap0wkwq4s-wayqt-0.3.0 --libdir=/nix/store/6fr13m6xk038fry4z46v858ap0wkwq4s-wayqt-0.3.0/lib --libexecdir=/nix/store/6fr13m6xk038fry4z46v858a>
The Meson build system
Version: 1.9.1
Source dir: /build/source
Build dir: /build/source/build
Build type: native build
Project name: WayQt
Project version: 0.3.0
C compiler for the host machine: gcc (gcc 14.3.0 "gcc (GCC) 14.3.0")
C linker for the host machine: gcc ld.bfd 2.44
C++ compiler for the host machine: g++ (gcc 14.3.0 "g++ (GCC) 14.3.0")
C++ linker for the host machine: g++ ld.bfd 2.44
Host machine cpu family: x86_64
Host machine cpu: x86_64
Found pkg-config: YES (/nix/store/0skggkamysbh0ksc3582lb69wzrpabcg-pkg-config-wrapper-0.29.2/bin/pkg-config) 0.29.2
Run-time dependency qt6 (modules: Core, Gui, WaylandClient) found: YES 6.10.0 (pkg-config)
Program qmake6 found: YES (/nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/bin/qmake6)
Run-time dependency wayland-client found: YES 1.24.0
Library rt found: YES
Program wayland-scanner found: YES (/nix/store/pd0fbk9yrygb8c5p36j4cazpf6lw8v75-wayland-scanner-1.24.0-bin/bin/wayland-scanner)
Detecting Qt6 tools
Run-time dependency qt6 (modules: Core) found: YES 6.10.0 (pkg-config)
Program /nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/bin/qmltyperegistrar found: NO
Program /nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/libexec/qmltyperegistrar found: NO
Program qmltyperegistrar6 found: NO
Program qmltyperegistrar-qt6 found: NO
Program qmltyperegistrar found: NO
Program /nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/bin/moc found: NO
Program /nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/libexec/moc found: YES 6.10.0 6.10.0 (/nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/libexec/moc)
Program /nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/bin/lrelease found: NO
Program /nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/libexec/lrelease found: NO
Program lrelease6 found: NO
Program lrelease-qt6 found: NO
Program lrelease found: NO
Program /nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/bin/rcc found: NO
Program /nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/libexec/rcc found: YES 6.10.0 6.10.0 (/nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/libexec/rcc)
Program /nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/bin/uic found: NO
Program /nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/libexec/uic found: YES 6.10.0 6.10.0 (/nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/libexec/uic)
Program /nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/bin/qmlcachegen found: NO
Program /nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/libexec/qmlcachegen found: NO
Program qmlcachegen6 found: NO
Program qmlcachegen-qt6 found: NO
Program qmlcachegen found: NO

meson.build:126:8: ERROR: Include dir /nix/store/pkr8v6abdl7y49jw2z2i0w95zzdbsqar-qtwayland-6.10.0/include/QtWaylandGlobal/6.10.0 does not exist.

A full log can be found at /build/source/build/meson-logs/meson-log.txt
```

### Additional context

/build/source/build/meson-logs/meson-log.txt doesn't exist

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.16.12, NixOS, 25.11 (Xantusia), 25.11.20251019.5e2a59a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/7agp54mgffm9m1wc1kgmkm37pvy18qhf-source`

### Notify maintainers

@arthsmn 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/455827
