From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: masterpdfeditor5: Segfault when saving edited PDF
Date: Sat, 23 May 2026 04:16:46 +0000
Message-ID: <523228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/523228
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

Please select a version.

### Describe the bug

PDF editing with the latest masterpdfeditor5 appears to fail if one tries to save an edited PDF:

```
$ masterpdfeditor5

OpenSSL version number "30600020"
14:07:04 22.05.26  Main:  Main window initilization finished
14:07:04 22.05.26  MainWindow:  Fetched files from context menu: 0
14:07:04 22.05.26  MainWindow:  Initialization finished
14:07:04 22.05.26  Main:  Show main window
14:07:06 22.05.26  MainWindow:  Try open file: /x.pdf
14:07:06 22.05.26  Autosave Manager:  Autosave off, no file was added.
14:07:06 22.05.26  MainWindow:  After open file: /x.pdf
14:07:06 22.05.26  MainWindow:  Is open: 0
14:07:36 22.05.26  QDocTab:  Saving current document.
zsh: segmentation fault (core dumped)  masterpdfeditor5
```

I checked the coredump it and it's something like:

```
Executable:
ELF 64-bit x86-64, stripped
BuildID[sha1]=a8ab497ede2b29098e64c15bd2346fdb554a3b6b

Crash:
SIGSEGV while saving PDF
masterpdfeditor5 + 0x62f33a
Full stack has frames #0-#12 inside masterpdfeditor5, followed by Qt QAction/QMenu dispatch.

Master PDF Editor 5.9.98 on NixOS
Crash while saving ./x.pdf
Signal: SIGSEGV
Crashing frame:
#0 masterpdfeditor5 + 0x62f33a
Call chain includes:
masterpdfeditor5 + 0x33cc06
masterpdfeditor5 + 0x44c8d6
masterpdfeditor5 + 0x42c757
masterpdfeditor5 + 0x1f8d7e
masterpdfeditor5 + 0x1f8f09
masterpdfeditor5 + 0x4e0314
masterpdfeditor5 + 0x394ec4
masterpdfeditor5 + 0x38d71e
masterpdfeditor5 + 0x27cf44
masterpdfeditor5 + 0x27eca7
masterpdfeditor5 + 0xb6910a
masterpdfeditor5 + 0xb6a8b3
then Qt QAction/QMenu dispatch 
```

Hopefully someone else can try the recent masterpdfeditor to confirm if they see this problem as well, and maybe then we can upgrade or downgrade the last known good version.

### Steps to reproduce

Just open masterpdfeditor5 on any PDF, add some text, and save it.

### Expected behaviour

It should just save with no problems. If registered, no watermarks.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 ♖ nix-shell -p nix-info --run "nix-info -m"                                                                                                                                     pts/5 4:10:18
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.77, MatrixAI Dell 3490 (Cypher), noversion, nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/cncbwybi5fswwjkg9c76cgwm0bh6wsr9-sourc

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
GitHub: https://github.com/NixOS/nixpkgs/issues/523228
