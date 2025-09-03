From: "andreas-roehler" <andreas-roehler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Emacs: /run/user/1000/emacs owned by root:
Date: Wed, 03 Sep 2025 14:43:17 +0000
Message-ID: <439877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439877
X-GitHub-Login: andreas-roehler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

When running Emacs as root, afterward directory /run/user/1000/emacs is no longer owned by user, but by root:

drwx------  2 root  root   60  3. Sep 14:51 emacs

This blocks Emacs in userspace.

### Steps to reproduce

From bash, su root. Start Emacs as root. Edit configuration.nix.

### Expected behaviour

User Emacs starts.

### Screenshots

_No response_

### Relevant log output
```console
Debugger entered--Lisp error: (error "‘/run/user/1000/emacs’ is not a safe directory because it is not owned by you (owner = System administrator (0))")
  error("`%s' is not a safe directory because %s" "/run/user/1000/emacs" "it is not owned by you (owner = System administrator (0))")
  server-ensure-safe-dir("/run/user/1000/emacs/")
  server-start()
  (if (server-running-p server-name) nil (server-start))
  load-with-code-conversion("/home/my-name/.gnu-emacs-latest" "/home/my-name/.gnu-emacs-latest" nil nil)
  load("/home/my-name/.gnu-emacs-latest")
  (cond ((string-match "^23" emacs-version) (setq custom-file (expand-file-name "~/.gnu-emacs23-cvs-custom")) (load (expand-file-name "~/.gnu-emacs23-all-cvs"))) ((string-match "^24" emacs-version) (setq custom-file (expand-file-name "~/.gnu-emacs24-custom")) (load (expand-file-name "~/.gnu-emacs24"))) ((string-match "^26" emacs-version) (load (expand-file-name "~/.gnu-emacs26")) (setq custom-file (expand-file-name "~/.gnu-emacs26-custom"))) ((string-match "^27" emacs-version) (defvar ar-emacs-dir "/usr/share/emacs/27.1/lisp") (load (expand-file-name "~/.gnu-emacs27")) (setq custom-file (expand-file-name "~/.gnu-emacs27-custom"))) ((string-match "^29" emacs-version) (defvar ar-emacs-dir "/usr/share/emacs/29.1/lisp") (load (expand-file-name "~/.gnu-emacs29")) (setq custom-file (expand-file-name "~/.gnu-emacs29-custom"))) (t (setq custom-file (expand-file-name "~/.gnu-emacs-latest-custom")) (load (expand-file-name "~/.gnu-emacs-latest"))))
  load-with-code-conversion("/home/my-name/.emacs" "/home/my-name/.emacs" t t)
  load("~/.emacs" noerror nomessage)
  #f(compiled-function () #<bytecode 0x81a84e5553e5690>)()
  #f(compiled-function () #<bytecode -0x4307d7bb01d2857>)()
  handler-bind-1(#f(compiled-function () #<bytecode -0x4307d7bb01d2857>) (error) startup--debug)
  startup--load-user-init-file(#f(compiled-function () #<bytecode 0xa025edd80232495>) #f(compiled-function () #<bytecode 0x731968ef8c7b19b>) t)
  command-line()
  normal-top-level()
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.44, NixOS, 25.05 (Warbler), 25.05.809350.0e6684e6c575`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos-25.05, nixpkgs-unstable"`
 - nixpkgs: `/nix/store/sccn471n09ql4h7933hvd0hvynylkdmr-nixos-25.05/nixos`

### Notify maintainers

@AndersonTorres
@adisbladis
@jwiegley
@lovek323
@matthewbauer
@panchoh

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
GitHub: https://github.com/NixOS/nixpkgs/issues/439877
