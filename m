From: "mikinol" <mikinol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wireshark: slow startup due to 1.7M+ failed access() syscalls for hicolor icons via XDG_DATA_DIRS
Date: Sat, 07 Nov 2026 14:31:00 +0000
Message-ID: <584512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/584512
X-GitHub-Login: mikinol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Wireshark takes around 5 to 10 seconds to start on NixOS. Profiling the execution with strace shows that the application performs over 1,770,000 access() / statx() system calls returning ENOENT.

This is caused by Qt attempting to look up hicolor icons across every single path present in XDG_DATA_DIRS.
XDG_DATA_DIRS=/nix/store/b11wry2dn6sl8arbcby41k31f65whhfx-wireshark-qt-4.6.8/share:/nix/store/f0fiqn9dnivd4ihirkij2vmbbgflykxw-gsettings-desktop-schemas-50.1/share/gsettings-schemas/gsettings-desktop-schemas-50.1:/nix/store/518lhxlcf2pmdg9g0m61b5mx04srbfk5-gtk+3-3.24.52/share/gsettings-schemas/gtk+3-3.24.52:/home/mikinol/.nix-profile/share:/nix/profile/share:/home/mikinol/.local/state/nix/profile/share:/etc/profiles/per-user/mikinol/share:/nix/var/nix/profiles/default/share:/run/current-system/sw/share


### Steps to reproduce

- run and instantly close after window shows: `time wireshark`
- Observe the startup delay (around 5–10 seconds).
- (Optional) Run under strace to count the failing syscalls.

### Minimal reproducer

```nix

```

### Expected behaviour

Wireshark should launch almost instantly (under 1 second) without scanning every path in XDG_DATA_DIRS for system icons.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

Removing XDG_DATA_DIRS fixes the issue:
```
wireshark = pkgs.symlinkJoin {
    name = "wireshark";
    paths = [pkgs.wireshark];
    nativeBuildInputs = [pkgs.makeWrapper];
    postBuild = "wrapProgram $out/bin/wireshark --set XDG_DATA_DIRS \"\"";
  };
```

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.53, NixOS, 26.05 (Yarara), 26.05.20260925.f5c082a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"home-manager-25.11.tar.gz, nixos-25.11, nixos-unstable"`
 - nixpkgs: `/nix/store/q6zfrswar6d0fkihnxc198vmkdxrmvq5-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/584512
