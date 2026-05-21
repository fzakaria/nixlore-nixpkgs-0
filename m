From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] lib.generators.toGitINI: performance improvements
Date: Thu, 21 May 2026 22:33:23 +0000
Message-ID: <522818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522818
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I use toGitINI in my personal devshell, and while eval profiling, I've noticed it being slower than I expected. The core issue is that rewriting the attributes to use `"a.b".c` syntax performs an expensive recursion over every single attribute - but most gitconfig settings don't have a depth of 3. This means we're performing a lot of redundant computation on attributes that aren't going to change at all. Instead, we now partition the toplevel attributes based on whether they require rewriting, and if they don't, just keep them the same.

Here's a stats diff for all the commits, running `toGitINI` on my personal settings:
```json
{
  "attrset": {
    "lookups": 48,
    "merges": 1,
    "mergeCopies": 21
  },
  "list": {
    "concats": -59
  },
  "parser": {
    "expressions": null
  },
  "memory": {
    "envs": -40696,
    "list": -10088,
    "sets": -11520,
    "symbols": 15,
    "values": false,
    "total": -62289
  },
  "speed": {
    "primops": -1764,
    "functionCalls": -1864,
    "thunksMade": -1578,
    "thunksAvoided": -2778
  }
}
```
These correspond to:

- 55.0% less memory
- 61.8% less function calls
- 46.0% less thunks made
- 63.7% less thunks avoided

Big wins! The real-time win is quite small, because this function isn't _that_ expensive - just more expensive than it needs to be.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/522818
base-commit: d44203917467e4a1dad69d822a3c2f49e96ab2b3
