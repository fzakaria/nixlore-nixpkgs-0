From: "sochotnicky" <sochotnicky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: emacs: CVE-2026-108976 backport broke tramp
Date: Sat, 17 Oct 2026 12:42:39 +0000
Message-ID: <575236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/575236
X-GitHub-Login: sochotnicky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

https://github.com/NixOS/nixpkgs/pull/573455 backported a CVE fix. However that fix depends on `tramp-get-connection-local-criteria` function which is not present in emacs 30.2 (it's introduced in 31.x I think).

In my case it showed up as vertico error when browsing projects (some of which were remote).

I worked around this by adding following to my config:
```
(unless (fboundp 'tramp-get-connection-local-criteria)
  (defun tramp-get-connection-local-criteria (vec)
    (append
     '(:application tramp)
     (and-let* ((method (tramp-file-name-method vec)))
       `(:protocol ,(substring-no-properties method)))
     (and-let* ((user-domain (tramp-file-name-user-domain vec)))
       `(:user ,(substring-no-properties user-domain)))
     (and-let* ((host-port (tramp-file-name-host-port vec)))
       `(:machine ,(substring-no-properties host-port))))))
```

Given we're close to 26.11 being out and 26.05 being deprecated maybe this can be ignored (though I suppose it also impacts macport which is still 30.x even in unstable?)



### Steps to reproduce

Before the backport
```
$  nix shell github:NixOS/nixpkgs/946485b4bb55bcc7bc3bb8ecc9678c762c56836f#emacs30 -c \
  emacs -Q --batch --eval '(progn (require (quote tramp)) (prin1 (tramp-dissect-file-name "/ssh:localhost:/tmp/")))'
(tramp-file-name "ssh" nil nil "localhost" nil "/tmp/" nil)
```

After:
```
 $  nix shell github:NixOS/nixpkgs/6024b78437400b504b83c5c9feda24ae000cdaf2#emacs30 -c \
  emacs -Q --batch --eval '(progn (require (quote tramp)) (prin1 (tramp-dissect-file-name "/ssh:localhost:/tmp/")))'

Error: void-function (tramp-get-connection-local-criteria)
  tramp-get-connection-local-criteria((tramp-file-name "ssh" nil nil "localhost" nil "/tmp/" nil))
  tramp-dissect-file-name("/ssh:localhost:/tmp/")
  (prin1 (tramp-dissect-file-name "/ssh:localhost:/tmp/"))
  (progn (require 'tramp) (prin1 (tramp-dissect-file-name "/ssh:localhost:/tmp/")))
  eval((progn (require 'tramp) (prin1 (tramp-dissect-file-name "/ssh:localhost:/tmp/"))) t)
  command-line-1(("--eval" "(progn (require (quote tramp)) (prin1 (tramp-dissect-file-name \"/ssh:localhost:/tmp/\")))"))
  command-line()
  normal-top-level()
Symbol’s function definition is void: tramp-get-connection-local-criteria
```

### Minimal reproducer

```nix

```

### Expected behaviour

Tramp should continue working in a stable release :-)

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 $  nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.11, NixOS, 26.05 (Yarara), 26.05.20261017.650c0bc`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.3
System type: x86_64-linux
Additional system types: aarch64-linux, i686-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/w0rm/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/w0rm/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/w0rm/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/w0rm/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/w0rm/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/jv75zq7wlsgbp1bi3wxiz9kr0ykc8gbz-lix-2.94.3/share`
 - channels(root): `""`
 - channels(w0rm): `"nixpkgs-23.05, nixpkgs-unstable"`
 - nixpkgs: `/home/w0rm/.nix-defexpr/50-home-manager/nixpkgs`

### Notify maintainers

Cc: @panchoh @jian-lin 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/575236
