From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] lib.modules.collectStructuredModules: performance cleanups
Date: Thu, 04 Jun 2026 15:51:59 +0000
Message-ID: <528010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528010
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wanted to stop calling this function altogether in the main path, since computing the structured representation is a waste of time if `disabled == []`, but I ran into some issues with recursive `disabledModules` that made it a more controversial patch than I'd like. Instead, I'm going for some incremental wins on collectStructuredModules. Since this is a relatively focused PR, I'm putting it up separately from my other patches.

We now don't include `disabledModules` and `imports` in a module if they're not defined in the original module definition. This lets us avoid recursing a layer deeper if a module has no imports. I think this only leaks to users via the `private` attribute - so I can add a release note if preferred, but there's already a warning on it.

Stats diff for my personal config:
```json
{
  "attrset": {
    "lookups": "-3.44%",
    "merges": "+0%",
    "mergeCopies": "-0.08%"
  },
  "list": {
    "concats": "-17.8%"
  },
  "parser": {
    "expressions": "-0.03%"
  },
  "memoryBytes": {
    "envs": "-1.83%",
    "list": "-2.27%",
    "sets": "-0.37%",
    "symbols": "-0.07%",
    "values": "-2.41%",
    "total": "-1.3%"
  },
  "speed": {
    "primops": "-4.1%",
    "functionCalls": "-3.07%",
    "thunksMade": "-3.38%",
    "thunksAvoided": "-1.71%"
  }
```
## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [x] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/528010
base-commit: a23f52eccc86f29abec9c04d80ad22348a01f8d2
