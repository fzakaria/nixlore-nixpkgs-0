From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/10] check-meta: targeted performance cleanups
Date: Mon, 03 Aug 2026 18:46:33 +0000
Message-ID: <548898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548898
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've done similar work on this file in the past - just continuing it.

There's a lot of places where we know info ahead-of-time based on `config`, and can avoid doing more expensive checks if so. The most impactful change from this is likely to be the third commit - anyone with `config.allowUnfree = true` should see a nice performance improvement, as they no longer have to check whether packages are unfree at all.

Stats diff on `pkgs.firefox` _without_ `allowUnfree = true`:
```json
{
  "attrset": {
    "lookups": "-3.48%",
    "merges": "+0.02%",
    "mergeCopies": "+0%"
  },
  "list": {
    "concats": "+0.01%"
  },
  "parser": {
    "expressions": "+0.02%"
  },
  "memoryBytes": {
    "envs": "-0.92%",
    "list": "+0.01%",
    "sets": "+0%",
    "symbols": "+0.01%",
    "values": "+0.01%",
    "total": "-0.06%"
  },
  "speed": {
    "primops": "-0.7%",
    "functionCalls": "-1.68%",
    "thunksMade": "+0.03%",
    "thunksAvoided": "-1.24%"
  }
}
```
And here's _with_ `allowUnfree = true` (set before and after, so we can see what difference the optimization makes):
```json
{
  "attrset": {
    "lookups": "-6.81%",
    "merges": "-0.2%",
    "mergeCopies": "-0.05%"
  },
  "list": {
    "concats": "-0.01%"
  },
  "parser": {
    "expressions": "-0.52%"
  },
  "memoryBytes": {
    "envs": "-1.5%",
    "list": "-0.19%",
    "sets": "-0.08%",
    "symbols": "-0.34%",
    "values": "-0.17%",
    "total": "-0.21%"
  },
  "speed": {
    "primops": "-1.09%",
    "functionCalls": "-2.58%",
    "thunksMade": "-0.28%",
    "thunksAvoided": "-1.6%"
  }
}
```
Also included is a bunch of cleanups to lower the number of function calls where possible. Something like this (toy example):
```nix
  allowUnfreePredicate = config.allowUnfreePredicate or (_: true):
  hasDeniedUnfreeLicenses = attrs: hasUnfreeLicense attrs && allowUnfreePredicate attrs
```
Can be simplified to a single function call when `allowUnfreePredicate` isn't defined:
```nix
	hasUnfreeLicense =
	  if config ? allowUnfreePredicate then
	    attrs: hasUnfreeLicense attrs && config.allowUnfreePredicate attrs
	  else
	    hasUnfreeLicense;
```
Optimizations like this were applied to several cases where predicates were relevant.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/548898
base-commit: 7acf45fcfe8c52cb11074436bf69f59616597295
