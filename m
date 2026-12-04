From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: joplin-desktop: cannot manipulate clipboard
Date: Fri, 04 Dec 2026 08:51:28 +0000
Message-ID: <597420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/597420
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Describe the bug

When trying to copy or paste in the main editor, this error occurs in the developer console:

```
Uncaught (in promise) TypeError: Cannot read properties of undefined (reading 'readText')
    at Object.editorPaste (CodeMirror.tsx:117:35)
    at Object.textPaste (useEditorCommands.ts:78:11)
    at Object.execCommand (CodeMirror.tsx:171:98)
    at Object.execute (useWindowCommandHandler.ts:64:30)
    at executeInWindow (CommandService.ts:340:18)
    at execute (CommandService.ts:327:15)
    at run (useKeymap.ts:34:37)
    at runFor (/nix/store/zcwk8y5vi21p8xccxg63kcchvghsb2d7-joplin-desktop-3.7.24/share/joplin-desktop/resources/app.asar:1:1)
    at runHandlers (/nix/store/zcwk8y5vi21p8xccxg63kcchvghsb2d7-joplin-desktop-3.7.24/share/joplin-desktop/resources/app.asar:1:1)
    at Object.keydown (/nix/store/zcwk8y5vi21p8xccxg63kcchvghsb2d7-joplin-desktop-3.7.24/share/joplin-desktop/resources/app.asar:1:1)
```

This is because nixpkgs has a too new Electron that Joplin has not supported yet: Electron 44 introduced a breaking change that the `clipboard` module is removed from the render process.

### Steps to reproduce

Install `joplin-desktop`, run it, and try to copy or paste texts in the main editor.

### Minimal reproducer

```nix

```

### Expected behaviour

Copying and pasting work.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.119, NixOS, 26.05 (Yarara), 26.05.20261127.2ced669`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - nixpkgs: `/nix/store/z9ziznngssx0al11wsfypp4njfar36kh-source`

### Notify maintainers

@fugidev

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
GitHub: https://github.com/NixOS/nixpkgs/issues/597420
