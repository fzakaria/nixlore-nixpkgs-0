From: "novahahn" <novahahn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: emacsPackages.cask: fails to launch (Cannot open load file: No such file or directory, package-build)
Date: Tue, 23 Sep 2025 09:01:26 +0000
Message-ID: <445465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445465
X-GitHub-Login: novahahn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

cask fails to launch, apparently because it cannot find the dependency "package-build"

### Steps to reproduce

Run `cask` in an empty directory

### Expected behaviour

cask exits with the message "Cask file does not exist"

### Screenshots

_No response_

### Relevant log output
```console
nova@dionysus /t/empty> cask

Error: file-missing ("Cannot open load file" "No such file or directory" "package-build")
  require(package-build)
  byte-code("\306\211\211\307\304\310\311\10\"\"\312\11\32\33\34\35\36\26\36\27\313 \210\306\26\26\314\315!\204,\0\16\26\204(\0\316 \210\317\315!\210\320\321!\210\322\211\203X\0\211@\323\1!\204S\0\314\1!\204O\0\16\26\204K\0\316 \210\317\1!\210\320\1!\210\210A\2021\0.\6\210\324\325!\207" [cask-directory cask-bootstrap-dir package-user-dir package-archives load-path package--initialized nil add-to-list expand-file-name "package-build" (("gnu" . "https://elpa.gnu.org/packages/") ("melpa" . "https://melpa.org/packages/")) package-initialize package-installed-p cl-lib package-refresh-contents package-install require package-build (s f commander git epl shut-up cl-lib cl-generic eieio ansi) featurep provide cask-bootstrap package-archive-contents package-alist] 8)
  require(cask-bootstrap "/nix/store/gcp5xdn9c9mmbvv3ymg6nr18im8mg0q1-emacs-cask-0.9.0/share/emacs/site-lisp/elpa/cask-0.9.0/cask-bootstrap")
  #<subr F616e6f6e796d6f75732d6c616d626461_anonymous_lambda_101>(#<buffer  *load*> "/nix/store/gcp5xdn9c9mmbvv3ymg6nr18im8mg0q1-emacs-cask-0.9.0/share/emacs/site-lisp/elpa/cask-0.9.0/cask-cli.el")
  load-with-code-conversion("/nix/store/gcp5xdn9c9mmbvv3ymg6nr18im8mg0q1-emacs-cask-0.9.0/share/emacs/site-lisp/elpa/cask-0.9.0/cask-cli.el" "/nix/store/gcp5xdn9c9mmbvv3ymg6nr18im8mg0q1-emacs-cask-0.9.0/share/emacs/site-lisp/elpa/cask-0.9.0/cask-cli.el" nil t #<subr F616e6f6e796d6f75732d6c616d626461_anonymous_lambda_101>)
  command-line--load-script("/nix/store/gcp5xdn9c9mmbvv3ymg6nr18im8mg0q1-emacs-cask-0.9.0/share/emacs/site-lisp/elpa/cask-0.9.0/cask-cli.el")
  command-line-1(("-scriptload" "/nix/store/gcp5xdn9c9mmbvv3ymg6nr18im8mg0q1-emacs-cask-0.9.0/share/emacs/site-lisp/elpa/cask-0.9.0/cask-cli.el" "--" "install"))
  command-line()
  normal-top-level()
Cannot open load file: No such file or directory, package-build
nova@dionysus /t/empty [255]> ~/.local/bin/cask # Installed from git as per Cask README
Loading package information... 
Error: cask-no-cask-file ("/tmp/empty/Cask")
  signal(cask-no-cask-file ("/tmp/empty/Cask"))
  (if (f-file? (cask-file bundle)) (progn (let* (package-alist package-activated-list package-archives package-archive-contents (load-path load-path) (package-directory-list (eval (car (get 'package-directory-list 'standard-value)))) (package-load-list (eval (car (get 'package-load-list 'standard-value)))) (package-user-dir (cask-elpa-path bundle)) (package-gnupghome-dir "/home/nova/.emacs.d/elpa/gnupg")) (cask--use-environment bundle t t) :refresh t (let* ((--cl-rest-- (cask--dependencies-and-missing bundle)) (runtime (if (= (length --cl-rest--) 3) (car-safe (prog1 --cl-rest-- (setq --cl-rest-- (cdr --cl-rest--)))) (signal 'wrong-number-of-arguments (list '(runtime develop missing-dependencies &aux (dependencies (cask--uniq-dependencies (append runtime develop))) (total (length dependencies))) (length --cl-rest--))))) (develop (car-safe (prog1 --cl-rest-- (setq --cl-rest-- (cdr --cl-rest--))))) (missing-dependencies (car-safe (prog1 --cl-rest-- (setq --cl-rest-- (cdr --cl-rest--))))) (dependencies (cask--uniq-dependencies (append runtime develop))) (total (length dependencies))) (progn (if (or (not (boundp 'cask-cli--silent)) (not cask-cli--silent)) (progn (princ (ansi--concat :stderr (ansi-green "done") "\n") #'external-debugging-output))) (if (or (not (boundp 'cask-cli--silent)) (not cask-cli--silent)) (progn (princ (ansi--concat (ansi-green "Package operations: %d installs, %d removals\n" total 0)) nil))) (let ((upper-bound total) (counter 0)) (while (< counter upper-bound) (let ((inx counter)) (cask--install-dependency bundle (nth inx dependencies) inx total)) (setq counter (1+ counter)))) (if missing-dependencies (progn (signal 'cask-missing-dependencies missing-dependencies))))))) (signal 'cask-no-cask-file (list (cask-file bundle))))
  cask-install(#s(cask-bundle :name nil :version nil :description nil :runtime-dependencies nil :development-dependencies nil :path "/tmp/empty/" :patterns nil :sources nil))
  (progn (cask-install (cask-cli--bundle)))
  (condition-case err (progn (cask-install (cask-cli--bundle))) (cask-missing-dependencies (let ((missing-dependencies (cdr err))) (error "Some dependencies were not available: %s" (s-join ", " (mapcar #'symbol-name (mapcar #'cask-dependency-name missing-dependencies)))))) (cask-failed-initialization (let* ((data (cdr err)) (message (error-message-string (nth 0 data))) (output (nth 1 data))) (error "Package initialization failed: %s\nOutput:\n%s" message output))) (cask-failed-installation (let* ((data (cdr err)) (message (nth 0 data)) (output (nth 1 data))) (error "Package installation failed: %s\nOutput:\n%s" message output))))
  cask-cli/install()
  commander--handle-command(("install"))
  commander-parse(("install"))
  (if commander-parsing-done nil (commander-parse (or commander-args (cdr command-line-args-left))))
  #<subr F616e6f6e796d6f75732d6c616d626461_anonymous_lambda_101>(#<buffer  *load*> "/home/nova/.emacs.d/elpa/cask-0.9.1pre/cask-cli.el")
  load-with-code-conversion("/home/nova/.emacs.d/elpa/cask-0.9.1pre/cask-cli.el" "/home/nova/.emacs.d/elpa/cask-0.9.1pre/cask-cli.el" nil t #<subr F616e6f6e796d6f75732d6c616d626461_anonymous_lambda_101>)
  command-line--load-script("/home/nova/.emacs.d/elpa/cask-0.9.1pre/cask-cli.el")
  command-line-1(("-scriptload" "/home/nova/.emacs.d/elpa/cask-0.9.1pre/cask-cli.el" "--" "install"))
  command-line()
  normal-top-level()
Cask file does not exist: "/tmp/empty/Cask"
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.5, NixOS, 25.05 (Warbler), 25.05.809619.d179d77c139e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - channels(root): `"home-manager-25.05.tar.gz, nixos-25.05, nixos-hardware, nixos-unstable"`
 - nixpkgs: `/nix/store/3r0h6x7nl95fik5sqw5y9m9w6137kp8k-nixos-25.05/nixos`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/445465
