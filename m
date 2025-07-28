From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ente-desktop: autostart option not working
Date: Mon, 28 Jul 2025 15:52:56 +0000
Message-ID: <429122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429122
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

ente-desktop cannot auto-create a valid auto-start setting.

### Steps to reproduce

1. Open ente-desktop.
2. Settings -> Advanced -> Open Ente on Startup.
3. Log out.
4. Log in.
5. Ente didn't start.

### Expected behaviour

Ente auto-starts on next login

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

Ente creates a `~/.config/autostart/electron.desktop` with these contents:

```desktop
[Desktop Entry]
Type=Application
Version=1.0
Name=electron
Comment=electronstartup script
Exec=/nix/store/20j29sxcz6xsfn60laaap91hqraabpdn-electron-unwrapped-35.7.2/libexec/electron/electron --hidden
StartupNotify=false
Terminal=false
```

IMHO the `Exec` line should be just `ente-desktop`. If it points to an absolute path and, later, Ente updates, it would try to launch an Ente version that doesn't exist because it can be GC'd at some point.

In any case, that `Exec` doesn't seem correct.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.6-zen1, NixOS, 25.05 (Warbler), 25.05.20250721.92c2e04`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/fsfmxh9ls5a0p78ixchmi32axb8gsll6-source`


### Notify maintainers

@pinpox @yuyuyureka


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
GitHub: https://github.com/NixOS/nixpkgs/issues/429122
