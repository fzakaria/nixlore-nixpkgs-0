From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/12] lib.modules: performance optimizations (round 4)
Date: Wed, 02 Dec 2026 06:58:51 +0000
Message-ID: <596454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596454
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried out using NIX_COUNT_CALLS this time, and targeting the functions that were called most often. Stats difference for my personal config:
```json
{
  "attrset": {
    "lookups": "-3.55%",
    "merges": "-4.53%",
    "mergeCopies": "-0.22%"
  },
  "list": {
    "concats": null
  },
  "parser": {
    "expressions": "+0%"
  },
  "memoryBytes": {
    "envs": "-1.03%",
    "list": "+0%",
    "sets": "-0.66%",
    "symbols": "+0%",
    "values": "-0.52%",
    "total": "-0.67%"
  },
  "speed": {
    "primops": "-0.7%",
    "functionCalls": "-2.52%",
    "thunksMade": "-0.58%",
    "thunksAvoided": "-2.46%"
  }
}
```
Most of my time was spent trying changes that ended up regressing functionality or readability. I'm putting these up separately if you'd like to take a look during review, and try to massage them into something mergeable.

### Only iterating over modules once

Right now, `mergeModules'` takes `configs:` and transforms it into `rawDefinitionsByName`. But `configs` is only ever passed inline as a transformation of _other_ data ( `modules` and `rawDefinitionsByName.${name}`). So we could create  `rawDefinitionsByName` without the intermediate steps, and get the same result.

However, this inlining ended up as a pretty bad readability regression, since the `isAttrs` condition now has to be handled in multiple branches. But it would be a meaningful win, so judge the readability for yourself at 49ca4fb217d1.

### Avoiding function calls in `filterOverrides`

Currently, both `strip` and `getPrio` run separate `if _type or null == "override"` checks. This costs a lot of function calls. We could move this check upward, and end up with a happy path when the def _isn't_ of type `override`. However, my new version involved `head defs`, which added a fair amount of thunks. I wasn't able to see a real-time improvement, but maybe you will, and I'll cherry pick this in. Commit is ccce359e42e6.

### Only saving priorities if necessary

Right now, we always evaluate an option's `default` with `mkOptionDefault`, even if there's only one definition. This prevents a lot of wins, because `mergeDefinitions` can no longer take the happy path. However, fixing this isn't simple, because some home-manager modules do cursed stuff for detecting if a value is set:
```nix
  pointerCursorDefined = opts.highestPrio != (lib.mkOptionDefault { }).priority;
```
If we don't set the prio for the default, `highestPrio` falls back to 100 instead of 1500. This means that the axiom of "the highest prio is 1500 <=> the option only has a default specified" no longer holds. I think home-manager could write the same condition in an alternate way, but the commit as it stands is a change in behavior.

There might be a way to fix this by tweaking how highestPrio is handled, but I wasn't able to find it. Hopefully you can, because after forcibly disabling the check in home-manager, the stats are very good (5% less primops).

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
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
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
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/596454
base-commit: 65c898b324f3fc556f9c66c5153a642c60e5a178
