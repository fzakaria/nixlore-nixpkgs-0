From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/13] lib.modules: further performance cleanups
Date: Wed, 04 Nov 2026 06:37:50 +0000
Message-ID: <583020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583020
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just going through with my brain, NIX_SHOW_STATS, and an untrustworthy profiler. All `lib/modules` tests pass.

Stats diff for my own config:
```json
{
  "attrset": {
    "lookups": "-1.58%",
    "merges": "-6.07%",
    "mergeCopies": "-0.95%"
  },
  "list": {
    "concats": "-14.09%"
  },
  "parser": {
    "expressions": "+0%"
  },
  "memoryBytes": {
    "envs": "-6.15%",
    "list": "-0.88%",
    "sets": "-1.83%",
    "symbols": "+0%",
    "values": "-3.82%",
    "total": "-3.2%"
  },
  "speed": {
    "primops": "-7.01%",
    "functionCalls": "-7.97%",
    "thunksMade": "-4.82%",
    "thunksAvoided": "-5.71%"
  }
}
```
Of course, most of this is fluff. But my wall-time-evaluation goes from 4.923s to 4.883s (averaged with hyperfine over ten runs, for a 0.91% improvement).

I'd politely ask that reviewers post their own thoughts, rather than responding with whatever Claude says. If you must use an LLM, I can't stop you - but I ask that you do it in a separate PR.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/583020
base-commit: c256c8b9e699be0b045de6b78533d3dae1364409
