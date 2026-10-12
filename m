From: "sliedes" <sliedes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vscode: ASAR extraction loses executable permissions for bundled Copilot runtime
Date: Mon, 12 Oct 2026 00:13:28 +0000
Message-ID: <573021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/573021
X-GitHub-Login: sliedes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

## Symptom

copilot-chat does not work, failing to launch its native runtime:

```
2026-10-12 01:14:54.073 [info] [Copilot] Using bundled runtime path: /nix/store/bk3c6b88hgfk2jyi0wiaj31hp4r4lmn4-vscode-1.140.0/lib/vscode/resources/app/node_modules.asar.unpacked/@github/copilot-sdk-linux-x64/prebuilds/linux-x64/copilot-runtime
2026-10-12 01:14:54.080 [warning] [AgentService] provider initialization failed before Automations could refresh for copilotcli Cannot call write after a stream was destroyed
```

## Immediate cause

The binary is correctly present in the path, has even been `patchelf`'d, but lacks executable permissions:

```
$ ls -l /nix/store/bk3c6b88hgfk2jyi0wiaj31hp4r4lmn4-vscode-1.140.0/lib/vscode/resources/app/node_modules.asar.unpacked/@github/copilot-sdk-linux-x64/prebuilds/linux-x64/copilot-runtime
-r--r--r-- 1 root root 532696 Jan  1  1970 /nix/store/bk3c6b88hgfk2jyi0wiaj31hp4r4lmn4-vscode-1.140.0/lib/vscode/resources/app/node_modules.asar.unpacked/@github/copilot-sdk-linux-x64/prebuilds/linux-x64/copilot-runtime

$ file /nix/store/bk3c6b88hgfk2jyi0wiaj31hp4r4lmn4-vscode-1.140.0/lib/vscode/resources/app/node_modules.asar.unpacked/@github/copilot-sdk-linux-x64/prebuilds/linux-x64/copilot-runtime
/nix/store/bk3c6b88hgfk2jyi0wiaj31hp4r4lmn4-vscode-1.140.0/lib/vscode/resources/app/node_modules.asar.unpacked/@github/copilot-sdk-linux-x64/prebuilds/linux-x64/copilot-runtime: ELF 64-bit LSB pie executable, x86-64, version 1 (SYSV), dynamically linked, interpreter /nix/store/h4wfwic161kxrr74jlzla5lsm28hgary-glibc-2.44-25/lib/ld-linux-x86-64.so.2, for GNU/Linux 2.0.0, stripped

$ ldd /nix/store/bk3c6b88hgfk2jyi0wiaj31hp4r4lmn4-vscode-1.140.0/lib/vscode/resources/app/node_modules.asar.unpacked/@github/copilot-sdk-linux-x64/prebuilds/linux-x64/copilot-runtime
ldd: warning: you do not have execution permission for `/nix/store/bk3c6b88hgfk2jyi0wiaj31hp4r4lmn4-vscode-1.140.0/lib/vscode/resources/app/node_modules.asar.unpacked/@github/copilot-sdk-linux-x64/prebuilds/linux-x64/copilot-runtime'
	linux-vdso.so.1 (0x00007738324c2000)
	libpthread.so.0 => /nix/store/h4wfwic161kxrr74jlzla5lsm28hgary-glibc-2.44-25/lib/libpthread.so.0 (0x000077383242f000)
	libc.so.6 => /nix/store/h4wfwic161kxrr74jlzla5lsm28hgary-glibc-2.44-25/lib/libc.so.6 (0x0000773832200000)
	libdl.so.2 => /nix/store/h4wfwic161kxrr74jlzla5lsm28hgary-glibc-2.44-25/lib/libdl.so.2 (0x000077383242a000)
	/nix/store/h4wfwic161kxrr74jlzla5lsm28hgary-glibc-2.44-25/lib/ld-linux-x86-64.so.2 => /nix/store/h4wfwic161kxrr74jlzla5lsm28hgary-glibc-2.44-25/lib64/ld-linux-x86-64.so.2 (0x00007738324c4000)
```

As a quick test, adding this to `vscode.postFixup` fixes the issue:

```bash
chmod +x "$out/lib/vscode/resources/app/node_modules.asar.unpacked/@github/copilot-sdk-linux-x64/prebuilds/linux-x64/copilot-runtime"
```

## What I believe happened

https://github.com/NixOS/nixpkgs/blob/05ce45c399b16547a54b53433fdc922f345ff9e2/pkgs/applications/editors/vscode/generic.nix#L416

I believe the problem is that `asar extract` does not preserve executable permissions of files marked as unpacked in the original archive. The fix is to copy executable permissions from the files in the unpacked directory (I have a PR for this that fixes the issue for me).

### Steps to reproduce

Install vscode with `github.copilot-chat` as extension. Verify that `copilot-runtime` is not executable.

### Expected behaviour

Permissions are preserved.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.55, NixOS, 26.11 (Zokor), 26.11.20261011.62ba610`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.3
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/sliedes/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/sliedes/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/sliedes/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/sliedes/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/sliedes/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/06j1ymvybr8z3ckwyxw1bh87ahx1i938-lix-2.95.3/share`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/0r7xswpqa49y26bl05lydybpw86sywmq-source`


### Notify maintainers

@eadwu @bobby285271 @johnrtitor @JeffLabonte @wetrustinprize @oenu @yuannan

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
GitHub: https://github.com/NixOS/nixpkgs/issues/573021
