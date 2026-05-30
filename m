From: "rayhem" <rayhem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: omnissa-horizon-client: crashes with GLIBC_ABI_DT_X86_64_PLT not found when launched from GNOME desktop (regression in 26.05)
Date: Sat, 30 May 2026 21:39:47 +0000
Message-ID: <526135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/526135
X-GitHub-Login: rayhem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

# Description

`horizon-client` crashes immediately when launched from a GNOME desktop session via its `.desktop` file, whether triggered by clicking a `vmware-view://` protocol link or by launching the application directly from GNOME. The same binary works correctly when invoked from a terminal.

The crash does not produce a visible error; the application silently exits. The failure is only visible in the journal.

# Environment
 
- NixOS: 26.05
- Package: omnissa-horizon-client 2512
- Desktop environment: GNOME (GDM, Wayland session)
- GPU: NVIDIA (relevant to session LD_LIBRARY_PATH contents)


### Steps to reproduce

1. Install omnissa-horizon-client on NixOS 26.05 with a GNOME desktop
2. Log into a GNOME session
3. Either:
  - Navigate to a page that redirects to a `vmware-view://` URL and let Firefox open the handler, or
  - Run `gio open "vmware-view://test"` from a terminal, or
  - Double-click the Omnissa Horizon Client application in the GNOME app launcher
4. Observe the application fails to open

Running horizon-client directly from a terminal works correctly.

### Expected behaviour

The browser should correctly open vmware-view:// protocol links.

### Screenshots

_No response_

### Relevant log output

```console
horizon-client.desktop[742030]: /usr/lib/omnissa/horizon/bin/horizon-client:
/lib/libc.so.6: version `GLIBC_ABI_DT_X86_64_PLT' not found
(required by /nix/store/57iz36553175g3178pvxjij8z5rcsd4n-glibc-2.42-61/lib/libmvec.so.1)
```

### Additional context

# Root Cause

The GNOME session populates `LD_LIBRARY_PATH` with Nix store library paths (for GTK, GPU drivers, etc.), including `/nix/store/57iz36553175g3178pvxjij8z5rcsd4n-glibc-2.42-61/lib`. This leaks into the FHS chroot created by `buildFHSEnv`.

Inside the chroot, the dynamic linker resolves `libmvec.so.1` from the Nix store glibc 2.42 path (via the inherited `LD_LIBRARY_PATH`) rather than from the chroot's `/lib`. However, `libmvec.so.1` from glibc 2.42 requires the versioned symbol `GLIBC_ABI_DT_X86_64_PLT` from `libc.so.6`, which was introduced in `glibc 2.42`. The chroot's `/lib/libc.so.6` comes from an earlier glibc version and does not export this symbol, causing the linker to abort.

From a terminal, `LD_LIBRARY_PATH` is not set (or does not include the glibc 2.42 path), so the chroot resolves all glibc components consistently from its own `/lib`, and the binary launches successfully.

# Workaround

Override the system-level horizon-client.desktop with a user-level entry that clears `LD_LIBRARY_PATH` before entering the FHS chroot:

```
[Desktop Entry]
Name=Omnissa Horizon Client
Exec=env -u LD_LIBRARY_PATH /nix/store/…-omnissa-horizon-client-2512/bin/horizon-client %u
Type=Application
MimeType=x-scheme-handler/vmware-view;x-scheme-handler/horizon-client;
```

# AI Disclosure

Claude Code running locally did guide me to this solution and provided details for the writeup. I can verify the workaround does restore horizon functionality.

### System metadata

- system: `"x86_64-linux"`
- host os: `Linux 6.18.33, NixOS, 26.05 (Yarara), 26.05.20260528.ec942ba`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.34.7`
- channels(root): `"nixos-25.05"`
- nixpkgs: `/nix/store/lff22h6g4kvy848a7z8prfb0cgmy2hgy-source`

### Notify maintainers

@mhutter 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/526135
