From: "GustawXYZ" <GustawXYZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: emacs-tramp: Failes on untar step
Date: Wed, 19 Nov 2025 18:59:54 +0000
Message-ID: <463259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/463259
X-GitHub-Login: GustawXYZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

Tramp fails to build on NixOs. Error message: `Package does not untar cleanly into directory tramp-2.8.0.4/`

### Steps to reproduce

nixpkgs rev: 4c8cdd5b1a630e8f72c9dd9bf582b1afb3127d2c

### Expected behaviour

emacs tramp package builds

### Screenshots

_No response_

### Relevant log output

```console
structuredAttrs is enabled
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Parsing tar file...
Parsing tar file...done
Parsing tar file...
Parsing tar file...done

Error: error ("Package does not untar cleanly into directory tramp-2.8.0.4/")
  signal(error ("Package does not untar cleanly into directory tramp-2.8.0.4/"))
  error("Package does not untar cleanly into directory %s/" "tramp-2.8.0.4")
  package-untar-buffer("tramp-2.8.0.4")
  package-unpack(#s(package-desc :name tramp :version (2 8 0 4) :summary "Transparent Remote Access, Multiple Protocol" :reqs ((emacs (28 1))) :kind tar :archive nil :dir nil :ext>
  (let ((pkg-desc (if (derived-mode-p 'tar-mode) (package-tar-file-info) (package-buffer-info)))) (package-unpack pkg-desc) pkg-desc)
  elpa2nix-install-from-buffer()
  (progn (if is-tar (insert-file-contents-literally file) (insert-file-contents file)) (if is-tar (progn (tar-mode))) (elpa2nix-install-from-buffer))
  (unwind-protect (progn (if is-tar (insert-file-contents-literally file) (insert-file-contents file)) (if is-tar (progn (tar-mode))) (elpa2nix-install-from-buffer)) (and (buffer->
  (save-current-buffer (set-buffer temp-buffer) (unwind-protect (progn (if is-tar (insert-file-contents-literally file) (insert-file-contents file)) (if is-tar (progn (tar-mode)))>
  (let ((temp-buffer (generate-new-buffer " *temp*" t))) (save-current-buffer (set-buffer temp-buffer) (unwind-protect (progn (if is-tar (insert-file-contents-literally file) (ins>
  (let ((is-tar (string-match "\\.tar\\'" file))) (let ((temp-buffer (generate-new-buffer " *temp*" t))) (save-current-buffer (set-buffer temp-buffer) (unwind-protect (progn (if i>
  elpa2nix-install-file("/nix/store/lwxmc1d8lby5isgh60vjqjjx93nvwlpg-tramp-2.8.0.4.tar")
  (progn (setq byte-compile-error-on-warn (string= turn-compilation-warning-to-error "t")) (setq byte-compile-debug (string= ignore-compilation-error "nil")) (setq package-user-di>
  (let ((archive x0) (elpa x2) (turn-compilation-warning-to-error x4) (ignore-compilation-error x6)) (progn (setq byte-compile-error-on-warn (string= turn-compilation-warning-to-e>
  (if (null x7) (let ((archive x0) (elpa x2) (turn-compilation-warning-to-error x4) (ignore-compilation-error x6)) (progn (setq byte-compile-error-on-warn (string= turn-compilatio>
  (let* ((x6 (car-safe x5)) (x7 (cdr-safe x5))) (if (null x7) (let ((archive x0) (elpa x2) (turn-compilation-warning-to-error x4) (ignore-compilation-error x6)) (progn (setq byte->
  (if (consp x5) (let* ((x6 (car-safe x5)) (x7 (cdr-safe x5))) (if (null x7) (let ((archive x0) (elpa x2) (turn-compilation-warning-to-error x4) (ignore-compilation-error x6)) (pr>
  (let* ((x4 (car-safe x3)) (x5 (cdr-safe x3))) (if (consp x5) (let* ((x6 (car-safe x5)) (x7 (cdr-safe x5))) (if (null x7) (let ((archive x0) (elpa x2) (turn-compilation-warning-t>
  (if (consp x3) (let* ((x4 (car-safe x3)) (x5 (cdr-safe x3))) (if (consp x5) (let* ((x6 (car-safe x5)) (x7 (cdr-safe x5))) (if (null x7) (let ((archive x0) (elpa x2) (turn-compil>
  (let* ((x2 (car-safe x1)) (x3 (cdr-safe x1))) (if (consp x3) (let* ((x4 (car-safe x3)) (x5 (cdr-safe x3))) (if (consp x5) (let* ((x6 (car-safe x5)) (x7 (cdr-safe x5))) (if (null>
  (if (consp x1) (let* ((x2 (car-safe x1)) (x3 (cdr-safe x1))) (if (consp x3) (let* ((x4 (car-safe x3)) (x5 (cdr-safe x3))) (if (consp x5) (let* ((x6 (car-safe x5)) (x7 (cdr-safe >
  (let* ((x0 (car-safe command-line-args-left)) (x1 (cdr-safe command-line-args-left))) (if (consp x1) (let* ((x2 (car-safe x1)) (x3 (cdr-safe x1))) (if (consp x3) (let* ((x4 (car>
  (if (consp command-line-args-left) (let* ((x0 (car-safe command-line-args-left)) (x1 (cdr-safe command-line-args-left))) (if (consp x1) (let* ((x2 (car-safe x1)) (x3 (cdr-safe x>
  elpa2nix-install-package()
  command-line-1(("-l" "/nix/store/3dqdl3w07k2amg65q61q15qm6wanmfac-elpa2nix.el" "-f" "elpa2nix-install-package" "/nix/store/lwxmc1d8lby5isgh60vjqjjx93nvwlpg-tramp-2.8.0.4.tar" "/>
  command-line()
  normal-top-level()
Package does not untar cleanly into directory tramp-2.8.0.4/
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.53, NixOS, 25.05 (Warbler), 25.05.20251016.98ff3f9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/nix/store/rfxbkh3034xxfcl337qp6an9fad7mxlq-source`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/463259
