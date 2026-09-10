From: "de-odex" <de-odex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: plasma-workspace: fontconfig patch prevents saving font settings outside of Nix
Date: Thu, 10 Sep 2026 09:26:44 +0000
Message-ID: <561864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/561864
X-GitHub-Login: de-odex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

the plasma-workspace package applies [a patch for fontconfig](https://github.com/NixOS/nixpkgs/blob/master/pkgs/kde/plasma/plasma-workspace/fontconfig.patch) that includes code that was reverted in [KDE plasma-workspace 396f619](https://github.com/KDE/plasma-workspace/commit/396f619c5b481813647e56dbd7915062128f5454) for overwriting unsaved edits.

the m_doc.clear() and parseConfigFile(m_file) hunks should be removed from the patch.

DISCLOSURE: an LLM (OpenAI Codex) was used to assist in diagnosing the issue.

### Steps to reproduce

1. use kde plasma on nixos unstable 26.11
2. attempt to edit any fontconfig settings on kde's settings program/kde's font setting applet

### Expected behaviour

1. settings save as usual. instead, currently, settings never save and are always reverted to defaults.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
fetching path input 'path:/nix/store/j0xsrr9a6dx6b4rf3lnzmak43ff82cs6-source'
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.6-cachyos-lto, NixOS, 26.11 (Zokor), 26.11.20260908.d6524aa`
 - multi-user?: `yes`
 - sandbox: `yes`
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
 - version: `nix-env (Lix, like Nix) 2.95.2
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/odexine/.config/nix/nix.conf:/nix/store/rcdyzhqldppmx2vnzdc1zkdwpbybwpmw-baloo-6.28.0/etc/xdg/nix/nix.conf:/nix/store/rrv04j7i39m9y5w0xgfiv81ps7j9raja-plasma-workspace-6.7.4/etc/xdg/nix/nix.conf:/nix/store/afl7gc9aq31k2hqdd80kc0qci9pgallc-kglobalacceld-6.7.4/etc/xdg/nix/nix.conf:/home/odexine/.config/kdedefaults/nix/nix.conf:/home/odexine/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/odexine/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/odexine/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/odexine/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/i3x3d9ym1ja94vpjn14in2snyg2rpnnn-lix-2.95.2/share`
 - nixpkgs: `/nix/store/j0xsrr9a6dx6b4rf3lnzmak43ff82cs6-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/561864
