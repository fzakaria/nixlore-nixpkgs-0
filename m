From: "Berna-L" <Berna-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: iosevka: error when trying to build on aarch64-darwin
Date: Tue, 16 Jun 2026 11:44:26 +0000
Message-ID: <532294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/532294
X-GitHub-Login: Berna-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

When trying to generate a derivation with Iosevka 34.4.0, it fails when trying to build some of the files on aarch64-darwin.

(The full log is too long and doesn´t fit in the "Log output" field, also uploaded it as [error-iosevka.log](https://github.com/user-attachments/files/28999794/error-iosevka.log) )

### Steps to reproduce

1. Add `iosevka` package to a nix configuration on aarch64-darwin while on channel nixos-unstable (or equivalent on flakes).
2. Try to build the derivation.

### Expected behaviour

The build should be successful.

### Screenshots

_No response_

### Relevant log output

```console
[INFO] Target Finished Builtin::File::dist/Iosevka/TTF-Unhinted/Iosevka-ExtraLight.ttf
[ERROR] Target Error Error: Build for 'Builtin::File::.build/TTF/Iosevka/Iosevka-ExtraLight.ttfa.txt' is cancelled.
    at Director.cancelled (/nix/var/nix/b/6n5ml6fkn0n9cg0dqk9g0n8j8r/source/node_modules/verda/lib/core/director.js:59:45)
    at Director.unhalt (/nix/var/nix/b/6n5ml6fkn0n9cg0dqk9g0n8j8r/source/node_modules/verda/lib/core/director.js:251:24)
    at async ProgressImpl.unhalt (/nix/var/nix/b/6n5ml6fkn0n9cg0dqk9g0n8j8r/source/node_modules/verda/lib/core/progress-impl.js:52:9)
    at async BuildContextImpl._ordered (/nix/var/nix/b/6n5ml6fkn0n9cg0dqk9g0n8j8r/source/node_modules/verda/lib/core/director.js:459:9)
    at async BuildContextImpl.need (/nix/var/nix/b/6n5ml6fkn0n9cg0dqk9g0n8j8r/source/node_modules/verda/lib/core/director.js:480:9)
    at async FileRule.FRecipe (file:///nix/var/nix/b/6n5ml6fkn0n9cg0dqk9g0n8j8r/source/verdafile.mjs:559:3)
    at async FileRule.build (/nix/var/nix/b/6n5ml6fkn0n9cg0dqk9g0n8j8r/source/node_modules/verda/lib/rule-types/file.js:107:9) {
  Symbol(Verda::ExtError::PropertySingle): { system: true, hide: true }
}
[ERROR] Target Error Error: Build for 'Builtin::File::.build/TTF/Iosevka/Iosevka-ExtraLight.ttfa.txt' is cancelled.
    at Director.cancelled (/nix/var/nix/b/6n5ml6fkn0n9cg0dqk9g0n8j8r/source/node_modules/verda/lib/core/director.js:59:45)
    at Director.unhalt (/nix/var/nix/b/6n5ml6fkn0n9cg0dqk9g0n8j8r/source/node_modules/verda/lib/core/director.js:251:24)
    at async ProgressImpl.unhalt (/nix/var/nix/b/6n5ml6fkn0n9cg0dqk9g0n8j8r/source/node_modules/verda/lib/core/progress-impl.js:52:9)
    at async BuildContextImpl._ordered (/nix/var/nix/b/6n5ml6fkn0n9cg0dqk9g0n8j8r/source/node_modules/verda/lib/core/director.js:459:9)
    at async BuildContextImpl.need (/nix/var/nix/b/6n5ml6fkn0n9cg0dqk9g0n8j8r/source/node_modules/verda/lib/core/director.js:480:9)
    at async FileRule.FRecipe (file:///nix/var/nix/b/6n5ml6fkn0n9cg0dqk9g0n8j8r/source/verdafile.mjs:559:3)
    at async FileRule.build (/nix/var/nix/b/6n5ml6fkn0n9cg0dqk9g0n8j8r/source/node_modules/verda/lib/rule-types/file.js:107:9) {
  Symbol(Verda::ExtError::PropertySingle): { system: true, hide: true }
}
[ACTION] 'packages/font/src/merge-cache.mjs' {
  base: '.build/cache/200000-600000-0-sans.mpz',
  diff: '.build/TTF/Iosevka/Iosevka-ExtendedExtraLight.cache.mpz',
  version: '34.4.0',
  freshAgeKey: '163a887b-cb64-401c-858d-1f2c1aed4903'
}
(node:9139) Warning: File descriptor 29 closed but not opened in unmanaged mode
(Use `node --trace-warnings ...` to show where the warning was created)
(node:9139) Warning: File descriptor 29 opened in unmanaged mode twice
(node:9139) Warning: File descriptor 29 closed but not opened in unmanaged mode
(node:9139) Warning: File descriptor 29 opened in unmanaged mode twice
(node:9139) Warning: File descriptor 29 closed but not opened in unmanaged mode
(node:9139) Warning: File descriptor 29 opened in unmanaged mode twice
(node:9139) Warning: File descriptor 29 closed but not opened in unmanaged mode
(node:9139) Warning: File descriptor 29 opened in unmanaged mode twice
(node:9139) Warning: File descriptor 29 closed but not opened in unmanaged mode
(node:9139) Warning: File descriptor 29 opened in unmanaged mode twice
(node:9139) Warning: File descriptor 29 closed but not opened in unmanaged mode
[ACTION] 'packages/font/src/merge-cache.mjs' {
  base: '.build/cache/100000-500000-33840-sans.mpz',
  diff: '.build/TTF/Iosevka/Iosevka-ThinItalic.cache.mpz',
  version: '34.4.0',
  freshAgeKey: '163a887b-cb64-401c-858d-1f2c1aed4903'
}
(node:9139) Warning: File descriptor 32 closed but not opened in unmanaged mode
(Use `node --trace-warnings ...` to show where the warning was created)
(node:9139) Warning: File descriptor 32 opened in unmanaged mode twice
(node:9139) Warning: File descriptor 32 closed but not opened in unmanaged mode
(node:9139) Warning: File descriptor 32 opened in unmanaged mode twice
(node:9139) Warning: File descriptor 32 closed but not opened in unmanaged mode
(node:9139) Warning: File descriptor 32 opened in unmanaged mode twice
(node:9139) Warning: File descriptor 32 closed but not opened in unmanaged mode
(node:9139) Warning: File descriptor 32 opened in unmanaged mode twice
(node:9139) Warning: File descriptor 32 closed but not opened in unmanaged mode
(node:9139) Warning: File descriptor 32 opened in unmanaged mode twice
(node:9139) Warning: File descriptor 32 closed but not opened in unmanaged mode
[INFO] Target Finished Builtin::File::dist/Iosevka/TTF-Unhinted/Iosevka-ExtendedExtraLight.ttf
[ERROR] Target Error Error: Build for 'Builtin::File::.build/TTF/Iosevka/Iosevka-ExtendedExtraLight.ttfa.txt' is cancelled.
    at Director.cancelled (/nix/var/nix/b/6n5ml6fkn0n9cg0dqk9g0n8j8r/source/node_modules/verda/lib/core/director.js:59:45)
    at Director.unhalt (/nix/var/nix/b/6n5ml6fkn0n9cg0dqk9g0n8j8r/source/node_modules/verda/lib/core/director.js:251:24)
    at async ProgressImpl.unhalt (/nix/var/nix/b/6n5ml6fkn0n9cg0dqk9g0n8j8r/source/node_modules/verda/lib/core/progress-impl.js:52:9)
    at async BuildContextImpl._ordered (/nix/var/nix/b/6n5ml6fkn0n9cg0dqk9g0n8j8r/source/node_modules/verda/lib/core/director.js:459:9)
    at async BuildContextImpl.need (/nix/var/nix/b/6n5ml6fkn0n9cg0dqk9g0n8j8r/source/node_modules/verda/lib/core/director.js:480:9)
    at async FileRule.FRecipe (file:///nix/var/nix/b/6n5ml6fkn0n9cg0dqk9g0n8j8r/source/verdafile.mjs:559:3)
    at async FileRule.build (/nix/var/nix/b/6n5ml6fkn0n9cg0dqk9g0n8j8r/source/node_modules/verda/lib/rule-types/file.js:107:9) {
  Symbol(Verda::ExtError::PropertySingle): { system: true, hide: true }
}
[ERROR] Target Error Error: Build for 'Builtin::File::.build/TTF/Iosevka/Iosevka-ExtendedExtraLight.ttfa.txt' is cancelled.
    at Director.cancelled (/nix/var/nix/b/6n5ml6fkn0n9cg0dqk9g0n8j8r/source/node_modules/verda/lib/core/director.js:59:45)
    at Director.unhalt (/nix/var/nix/b/6n5ml6fkn0n9cg0dqk9g0n8j8r/source/node_modules/verda/lib/core/director.js:251:24)
    at async ProgressImpl.unhalt (/nix/var/nix/b/6n5ml6fkn0n9cg0dqk9g0n8j8r/source/node_modules/verda/lib/core/progress-impl.js:52:9)
    at async BuildContextImpl._ordered (/nix/var/nix/b/6n5ml6fkn0n9cg0dqk9g0n8j8r/source/node_modules/verda/lib/core/director.js:459:9)
    at async BuildContextImpl.need (/nix/var/nix/b/6n5ml6fkn0n9cg0dqk9g0n8j8r/source/node_modules/verda/lib/core/director.js:480:9)
    at async FileRule.FRecipe (file:///nix/var/nix/b/6n5ml6fkn0n9cg0dqk9g0n8j8r/source/verdafile.mjs:559:3)
    at async FileRule.build (/nix/var/nix/b/6n5ml6fkn0n9cg0dqk9g0n8j8r/source/node_modules/verda/lib/rule-types/file.js:107:9) {
  Symbol(Verda::ExtError::PropertySingle): { system: true, hide: true }
}
Assertion failed: (errno == EINTR), function uv__io_poll, file kqueue.c, line 279.
/nix/store/h7wdlg8glf70h0y97apnwblbvrc3cwhl-stdenv-darwin/setup: line 1777:  9101 Abort trap: 6              npm run build --no-update-notifier --targets ttf::"$pname" -- --jCmd=$NIX_BUILD_CORES --verbosity=9
      9102 Done                       | cat
```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.5.0, macOS 26.5.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Lix, like Nix) 2.94.2
System type: aarch64-darwin
Additional system types: x86_64-darwin
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /Users/bernardo/.config/nix/nix.conf:/Users/bernardo/.nix-profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/bernardo/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/p6w4dpr0gry5yrs7xliq4xapyjqxbpfl-lix-2.94.2/share`
 - nixpkgs: `/nix/store/77dbgds155bbz3vd3qywq1sii07i5ljs-source`


### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers

@lunik1 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/532294
