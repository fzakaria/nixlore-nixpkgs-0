From: "jdelStrother" <jdelStrother@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: emacs: can't compile from source when sandboxed on aarch64-darwin (Tahoe)
Date: Fri, 15 May 2026 13:25:24 +0000
Message-ID: <520441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/520441
X-GitHub-Login: jdelStrother
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

With sandboxing enabled, I can't compile emacs on macOS Tahoe - it fails with `(file-error "Opening directory" "Operation not permitted" "/etc/ssl/certs")`

If I try to build emacs from source - eg:
```shell
nix-build --expr 'with import <nixpkgs> { } ; emacs.overrideAttrs(old: { postInstall = old.postInstall + "\necho yay"; })'
```
it fails when trying to load /etc/ssl/certs:
```
Eager macro-expansion failure: (file-error "Opening directory" "Operation not permitted" "/etc/ssl/certs")
```
/etc/ssl/certs is a world-readable but empty directory.

### Steps to reproduce

* Start up a brand-new Tahoe VM
* Install multi-user nix
* Add `sandbox=true` to /etc/nix/nix.conf, and restart nix-daemon.
* Run `nix-build --expr 'with import <nixpkgs> { } ; emacs.overrideAttrs(old: { postInstall = old.postInstall + "\necho yay"; })'`

### Expected behaviour

It successfully builds emacs

### Screenshots

[build.log](https://github.com/user-attachments/files/27802874/build.log)

### Relevant log output
```console
ELC+ELN  org/ox.elc
  ELC+ELN  org/ox-texinfo.elc
LANG=en_001.UTF-8 cannot be used, using en_US.UTF-8 instead.
LANG=en_001.UTF-8 cannot be used, using en_US.UTF-8 instead.
LANG=en_001.UTF-8 cannot be used, using en_US.UTF-8 instead.
LANG=en_001.UTF-8 cannot be used, using en_US.UTF-8 instead.
LANG=en_001.UTF-8 cannot be used, using en_US.UTF-8 instead.
LANG=en_001.UTF-8 cannot be used, using en_US.UTF-8 instead.
  INFO     Scraping 1565 files for loaddefs... 
  INFO     Scraping 1565 files for loaddefs...done
  INFO     Scraping 24 files for loaddefs... 
  INFO     Scraping 24 files for loaddefs...done
  ELC+ELN  org/org-macro.elc
LANG=en_001.UTF-8 cannot be used, using en_US.UTF-8 instead.
  ELC+ELN  org/org-element.elc
  ELC+ELN  org/oc.elc
  ELC+ELN  org/ol.elc
LANG=en_001.UTF-8 cannot be used, using en_US.UTF-8 instead.


Error: error ("org/ox.el" "Eager macro-expansion failure: (error \"Eager macro-expansion failure: (error \\\"Eager macro-expansion failure: (error \\\\\\\"Eager macro-expansion failure: (file-error \\\\\\\\\\\\\\\"Opening directory\\\\\\\\\\\\\\\" \\\\\\\\\\\\\\\"Operation not permitted\\\\\\\\\\\\\\\" \\\\\\\\\\\\\\\"/etc/ssl/certs\\\\\\\\\\\\\\\")\\\\\\\")\\\")\")")
Error: error ("org/ox-texinfo.el" "Eager macro-expansion failure: (error \"Eager macro-expansion failure: (error \\\"Eager macro-expansion failure: (error \\\\\\\"Eager macro-expansion failure: (file-error \\\\\\\\\\\\\\\"Opening directory\\\\\\\\\\\\\\\" \\\\\\\\\\\\\\\"Operation not permitted\\\\\\\\\\\\\\\" \\\\\\\\\\\\\\\"/etc/ssl/certs\\\\\\\\\\\\\\\")\\\\\\\")\\\")\")")
  signal(error ("org/ox-texinfo.el" "Eager macro-expansion failure: (error \"Eager macro-expansion failure: (error \\\"Eager macro-expansion failure: (error \\\\\\\"Eager macro-expansion failure: (file-error \\\\\\\\\\\\\\\"Opening directory\\\\\\\\\\\\\\\" \\\\\\\\\\\\\\\"Operation not permitted\\\\\\\\\\\\\\\" \\\\\\\\\\\\\\\"/etc/ssl/certs\\\\\\\\\\\\\\\")\\\\\\\")\\\")\")"))
  signal(error ("org/ox.el" "Eager macro-expansion failure: (error \"Eager macro-expansion failure: (error \\\"Eager macro-expansion failure: (error \\\\\\\"Eager macro-expansion failure: (file-error \\\\\\\\\\\\\\\"Opening directory\\\\\\\\\\\\\\\" \\\\\\\\\\\\\\\"Operation not permitted\\\\\\\\\\\\\\\" \\\\\\\\\\\\\\\"/etc/ssl/certs\\\\\\\\\\\\\\\")\\\\\\\")\\\")\")"))
  comp--native-compile("org/ox.el")
  comp--native-compile("org/ox-texinfo.el")
  batch-native-compile()
  batch-native-compile()
  batch-byte+native-compile()
  batch-byte+native-compile()
  command-line-1(("--eval" "(setq load-prefer-newer t byte-compile-warnings 'all)" "--eval" "(setq org--inhibit-version-check t)" "-l" "comp" "-f" "batch-byte+native-compile" "org/ox.el"))
  command-line()
  normal-top-level()
  command-line-1(("--eval" "(setq load-prefer-newer t byte-compile-warnings 'all)" "--eval" "(setq org--inhibit-version-check t)" "-l" "comp" "-f" "batch-byte+native-compile" "org/ox-texinfo.el"))
  command-line()
  normal-top-level()
org/ox.el: "Eager macro-expansion failure: (error \"Eager macro-expansion failure: (error \\\"Eager macro-expansion failure: (error \\\\\\\"Eager macro-expansion failure: (file-error \\\\\\\\\\\\\\\"Opening directory\\\\\\\\\\\\\\\" \\\\\\\\\\\\\\\"Operation not permitted\\\\\\\\\\\\\\\" \\\\\\\\\\\\\\\"/etc/ssl/certs\\\\\\\\\\\\\o\rg/ox-texinfo.el: "Eager macro-expansion failure: (error \"Eager macro-expansion failure: (error \\\"Eager macro-expansion failure: (error \\\\\\\\"E"a)g\e\r\ \m\acro-expansion failure: (file-error \\\\\\\\\\\\\\\"Opening directory\\\\\\\\\\\\\\\" \\\\\\\\\\\\\\\"Operation not permitted\\\\\\\\\\\\\\\" \\\\\\\\\\\\\\\"/etc/ssl/certs\\\\\\\\\\\\\")\\\")\")"
\\\\")\\\\\\\")\\\")\")"
make[3]: *** [Makefile:330: org/ox.elc] Error 255
make[3]: *** Waiting for unfinished jobs....
make[3]: *** [Makefile:330: org/ox-texinfo.elc] Error 255
LANG=en_001.UTF-8 cannot be used, using en_US.UTF-8 instead.
LANG=en_001.UTF-8 cannot be used, using en_US.UTF-8 instead.

Error: error ("org/org-element.el" "Eager macro-expansion failure: (error \"Eager macro-expansion failure: (error \\\"Eager macro-expansion failure: (error \\\\\\\"Eager macro-expansion failure: (file-error \\\\\\\\\\\\\\\"Opening directory\\\\\\\\\\\\\\\" \\\\\\\\\\\\\\\"Operation not permitted\\\\\\\\\\\\\\\" \\\\\\\\\\\\\\\"/etc/ssl/certs\\\\\\\\\\\\\\\")\\\\\\\")\\\")\")")
  signal(error ("org/org-element.el" "Eager macro-expansion failure: (error \"Eager macro-expansion failure: (error \\\"Eager macro-expansion failure: (error \\\\\\\"Eager macro-expansion failure: (file-error \\\\\\\\\\\\\\\"Opening directory\\\\\\\\\\\\\\\" \\\\\\\\\\\\\\\"Operation not permitted\\\\\\\\\\\\\\\" \\\\\\\\\\\\\\\"/etc/ssl/certs\\\\\\\\\\\\\\\")\\\\\\\")\\\")\")"))
  comp--native-compile("org/org-element.el")
  batch-native-compile()
  batch-byte+native-compile()
  command-line-1(("--eval" "(setq load-prefer-newer t byte-compile-warnings 'all)" "--eval" "(setq org--inhibit-version-check t)" "-l" "comp" "-f" "batch-byte+native-compile" "org/org-element.el"))
  command-line()
  normal-top-level()
org/org-element.el: "Eager macro-expansion failure: (error \"Eager macro-expansion failure: (error \\\"Eager macro-expansion failure: (error \\\\\\\"Eager macro-expansion failure: (file-error \\\\\\\\\\\\\\\"Opening directory\\\\\\\\\\\\\\\" \\\\\\\\\\\\\\\"Operation not permitted\\\\\\\\\\\\\\\" \\\\\\\\\\\\\\\"/etc/ssl/certs\\\\\\\\\\\\\\\")\\\\\\\")\\\")\")"
make[3]: *** [Makefile:330: org/org-element.elc] Error 255
make[3]: Leaving directory '/nix/var/nix/builds/nix-17919-3850684899/source/lisp'
make[2]: *** [Makefile:382: main-first] Error 2
make[2]: Leaving directory '/nix/var/nix/builds/nix-17919-3850684899/source/lisp'
make[1]: *** [Makefile:537: lisp] Error 2
make[1]: Leaving directory '/nix/var/nix/builds/nix-17919-3850684899/source'
make[1]: Entering directory '/nix/var/nix/builds/nix-17919-3850684899/source'
***
*** "make all" failed with exit status 2.
***
*** You could try to:
*** - run "make bootstrap", which might fix the problem
*** - run "make V=1", which displays the full commands invoked by make,
***   to further investigate the problem
***
make[1]: *** [Makefile:418: advice-on-failure] Error 2
make[1]: Leaving directory '/nix/var/nix/builds/nix-17919-3850684899/source'
make: *** [Makefile:374: all] Error 2

(full output is in build.log attachment)
```
### Additional context

I wonder if I needed to add cacerts to nativeBuildInputs, but that seems to give the same error.

The same problem doesn't occur in a fresh install of Sequoia.

Possibly related to https://github.com/NixOS/nix/issues/8485 ?

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.5.0, macOS 26.5`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/b6wbj91gx8jf90wdb5ck87f3awskbr2y-nixpkgs/nixpkgs`

### Are you using nix-darwin?

No, I am not using nix-darwin.

### Notify maintainers

@NixOS/darwin-core
@AndersonTorres @adisbladis @jwiegley @lovek323 @matthewbauer @panchoh

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/520441
