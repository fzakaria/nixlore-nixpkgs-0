From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] top-level/{default,impure,stage}: simplify and reduce package-set evaluation overhead
Date: Sun, 19 Jul 2026 00:16:31 +0000
Message-ID: <543362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543362
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Make argument forwarding explicit in impure.nix and stage.nix, and distinguish input values from their evaluated forms in default.nix. Also simplify config validation and check x86_64-darwin using the system string directly.

Clean up stage composition and use the bootstrap layer directly as the fixed-point base. Only add aliases, variants, package overrides, and internal overlays when they are relevant, avoiding unnecessary work in intermediate bootstrap package sets.

Keep aliases and variants available in the final package set, and add a regression test ensuring they are excluded from bootstrap stages.

Assisted-by: codex with gpt-5.6-sol-high

## Benchmarking

Stats diff for `pkgs.firefox`:

```json
{
  "attrset": {
    "lookups": "-0.01%",
    "merges": "-0.05%",
    "mergeCopies": "-4.75%"
  },
  "list": {
    "concats": "+0.03%"
  },
  "parser": {
    "expressions": "-0%"
  },
  "memoryBytes": {
    "envs": "-0.17%",
    "list": "-0.9%",
    "sets": "-3.55%",
    "symbols": "-0%",
    "values": "-2.14%",
    "total": "-2.57%"
  },
  "speed": {
    "primops": "-0.02%",
    "functionCalls": "-0.29%",
    "thunksMade": "-1.45%",
    "thunksAvoided": "-0.28%"
  }
}
```

Every counter above is exactly reproducible across runs except `memoryBytes.total`, which the garbage collector varies by a few MB per run, so that one is a median of 5 interleaved runs per side.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/543362
base-commit: 132e9b7a2b09891a3a7837a3db37c79b2a229847
