From: "NovaViper" <NovaViper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vesktop: Tray Icon not showing on KDE Plasma 6.11+ since bump, using wrong Electron version
Date: Mon, 31 Aug 2026 04:09:02 +0000
Message-ID: <558235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/558235
X-GitHub-Login: NovaViper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Hey since #553927 was merged; now the tray icon for Vesktop doesn't appear at all.

### Steps to reproduce

1. Update nixpkgs to version that contains 6a42e6aebdc57269e728b23ff53bc62a5369bd9e
2. Relaunch vesktop
3. Issue occurs 

### Expected behaviour

Tray icon should be appearing

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

I discovered that nixpkgs has Electron v43.4.1, which [the developers of Vesktop warned](https://github.com/Vencord/Vesktop/issues/1308#issuecomment-5385570471) against using versions newer than 43.2.0 since they seemingly cause the tray icon to break. So we need to somehow pin the Electron version for this package in particular.

Quick edit: Going back to Electron 42 (via pkgs.electron_42) fixes the issue too

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.48, NixOS, 26.11 (Zokor), 26.11.20260829.d2f6794`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.2`
 - nixpkgs: `/nix/store/h2n9jiwqq2dm2ikwyvmjkgzbraqhrblj-source`

### Notify maintainers

@schembriaiden @getchoo @Scrumplex @vgskye @pluiedev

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
GitHub: https://github.com/NixOS/nixpkgs/issues/558235
