From: "morphismz" <morphismz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: emacs: treesitter version mismatch
Date: Sat, 25 Apr 2026 16:57:27 +0000
Message-ID: <513404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513404
X-GitHub-Login: morphismz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

I've installed emacs with `treesit-grammars.with-all-grammars`. However, grammars for some languages seem to be broken (e.g., python, nix). I do not have syntax highlighting, ect.

An explicit error I receive is the following:

```
Error running timer: (treesit-query-error "Syntax error at" 358 "[\"as\" \"assert\" \"async\" \"await\" \"break\" \"case\" \"class\" \"continue\" \"def\" \"del\" \"elif\" \"else\" \"except\" \"exec\" \"finally\" \"for\" \"from\" \"global\" \"if\" \"import\" \"lambda\" \"match\" \"nonlocal\" \"pass\" \"print\" \"raise\" \"return\" \"try\" \"while\" \"with\" \"yield\" \"and\" \"in\" \"is\" \"not\" \"or\" \"not in\" \"is not\"] @font-lock-keyword-face ((identifier) @font-lock-keyword-face (#match \"\\\\`self\\\\'\" @font-lock-keyword-face))" "Debug the query with `treesit-query-validate'")
```

This seems to be due to a version mismatch:

```
(treesit-library-abi-version)
13
```
 versus
```
(treesit-library-abi-version 'nix)
15
```

and 

```
(treesit-language-abi-version 'python)
15
```

I believe this should all be the same value. 

### Steps to reproduce

Install emacs with ` `treesit-grammars.with-all-grammars` from emacs-packages.

### Expected behaviour

Tree sitter grammars should provide syntax highlight, not error out, etc.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.1, NixOS, 26.05 (Yarara), 26.05.20260422.0726a0e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.1
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/raymond-baker/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/raymond-baker/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/raymond-baker/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/raymond-baker/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf:/nix/store/l4vdimp6mw9frmmmy44mpngba1f7fkg8-gnome-settings-daemon-49.1/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/jldr7570kdzfqgmk3a5xkih8dpmxkqin-lix-2.94.1/share`
 - nixpkgs: `/nix/store/75bkaivfbwq3x8cs7155hag7hs1chjcx-source`

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/513404
