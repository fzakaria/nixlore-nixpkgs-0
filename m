From: "theunpleasantowl" <theunpleasantowl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Retroarch: Settings schema 'org.gtk.Settings.FileChooser' is not installed
Date: Wed, 26 Nov 2025 02:33:31 +0000
Message-ID: <465126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/465126
X-GitHub-Login: theunpleasantowl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Beta (25.11)

### Describe the bug

`retroarch` fails to launch:

```bash
➜ retroarch

(retroarch:127353): GLib-GIO-ERROR **: 21:29:36.002: Settings schema 'org.gtk.Settings.ColorChooser' is not installed
zsh: trace trap (core dumped)  retroarch
```

Adding the GTK gsettings-schemas folder to $XDG_DATA_DIRS fixes this:

$ XDG_DATA_DIRS="$XDG_DATA_DIRS:$(realpath $(nix eval --raw nixpkgs#gtk3)/share/gsettings-schemas/*)" retroarch

### Steps to reproduce

1. nix run nixpkgs#retroarch

### Expected behaviour

Retroarch window should start.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

Looks similar to https://github.com/nixos/nixpkgs/issues/456998

### System metadata

```bash
 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.8, NixOS, 25.11 (Xantusia), 25.11.20251124.a320ce8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/mj8s60rh7ramcjvq2ipaks1wxsmzkxh6-source`
```

### Notify maintainers

@matthewbauer @kolbycrouch @aanderse @edwtjo @hrdinka @thiagokokada

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/465126
