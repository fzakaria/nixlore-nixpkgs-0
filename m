From: "brw" <brw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: chatterino2: incorrect WM class on GNOME Wayland
Date: Fri, 17 Jul 2026 14:19:04 +0000
Message-ID: <542967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/542967
X-GitHub-Login: brw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

When starting Chatterino on GNOME Wayland the app instance does not seem to associate itself with the .desktop file, meaning it shows up separately in GNOME's dock and has no application icon. This seems to be because the WM class/app ID is missing the last part. It should be "com.chatterino.chatterino" (verified by building chatterino from source) but ends up being "com.chatterino.". I'm not sure why this happens. Maybe because of the wrapQtAppsHook wrapper? I'm kinda new to nix packaging so I'm also not sure how to debug this.

### Steps to reproduce

1. Run GNOME Wayland
2. Install chatterino2
3. Run chatterino
4. Observe WM class

### Expected behaviour

WM class/app ID should be `com.chatterino.chatterino`.

### Screenshots

https://github.com/user-attachments/assets/bc3dd890-517b-4d73-a406-8abbe32e32e5

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.3, NixOS, 26.11 (Zokor), 26.11.20260715.753cc8a-patched`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/1idms180igdck24bs1327f8l5pd6r2mz-source`

### Notify maintainers

@0Supa @nycodeghg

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
GitHub: https://github.com/NixOS/nixpkgs/issues/542967
