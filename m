From: "Myriade-Medieval" <Myriade-Medieval@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ly: Fails to login to shell
Date: Tue, 08 Dec 2026 13:54:51 +0000
Message-ID: <599258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599258
X-GitHub-Login: Myriade-Medieval
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Describe the bug

When selecting the "shell" option for login, it leads to a black screen with blinking cursor. Pressing Ctrl + C exits that state and returns to ly. Looking at ly's log, it tries to execute the default shell with xsession, which I'm guessing is not right. I do not have x11, however I don't think that's an issue because niri boots just fine with the xsession wrapper.

setting `services.displayManager.ly.settings.setup_cmd = "";` is a workaround that makes the bash session start just fine, however you get a warning: `Calling import-environment without a list of variable names is deprecated`


### Steps to reproduce

enable the ly package with `services.displayManager.ly.enable = true;`
try to log in in the shell, see it fail

### Minimal reproducer

```nix

```

### Expected behaviour

By default, Ly should be able to log into the shell 

### Screenshots

_No response_

### Relevant log output

```console
not booting into shell with setup_cmd as default:

2026-12-08 13:56:36 [info/auth/sys] executing: /run/current-system/sw/bin/bash -c  /nix/store/xw6zk9vh6i0xmwaaa7lvklky1jb0mdmx-xsession-wrapper  /run/current-system/sw/bin/bash


booting into shell with setup_cmd set empty:

2026-12-08 13:21:22 [info/auth/sys] executing: /run/current-system/sw/bin/bash -c    /run/current-system/sw/bin/bash


booting normally to niri with setup_cmd as default:

2026-12-08 13:56:06 [info/auth/sys] executing: /run/current-system/sw/bin/bash -c  /nix/store/xw6zk9vh6i0xmwaaa7lvklky1jb0mdmx-xsession-wrapper  niri-session


booting to niri with warning with setup_cmd empty:

2026-12-08 13:09:52 [info/auth/sys] executing: /run/current-system/sw/bin/bash -c    niri-session
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.66, NixOS, 27.05 (Axolotl), 27.05.20261201.c555305`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - nixpkgs: `/nix/store/r88gxcdviidyc9y0fgq4gnpfigl7z6bg-source`

### Notify maintainers

@zacharyarnaise 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/599258
