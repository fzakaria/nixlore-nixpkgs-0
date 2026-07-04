From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ci/eval: add opt-in instruction counting using perf
Date: Sat, 04 Jul 2026 16:20:40 +0000
Message-ID: <538429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538429
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This lays the foundations for a better real-time performance metric.

Right now, our CI produces the Eval Summary page, which gets its performance values from NIX_SHOW_STATS=1.  The vast majority of these values are deterministic (yet they still show a p value, which is slightly frustrating). However, the `cpu.time` attribute varies greatly between runs, and it's often better to ignore it. As discussed with @emilazy, it would be useful to provide a better metric here.

## What this PR does

We now provide an opt-in `countInstructions` flag, which can be used like this:
```
nix-build ci/eval -A singleSystem --arg countInstructions true
```
When it's enabled, the evaluation of all the chunks will be profiled with `perf` as such:
```nix
perf stat \
  --event instructions:u --field-separator , --output "$chunkOutputDir"/perf-output-file \
  bash -c runAllChunks
```
The number of instructions is then saved to $out/evalSystem/instructions. Other CI functions like `eval.combine` are now also aware of this file.

## How useful is this metric?

Funnily enough, even userspace instructions are nondeterministic. However, in my testing, it only seems to vary by about 0.1%. This is _much_ better than the current state of `cpu.time`.

I tested the new logic on my nixpkgs fork with a [PR of mine](https://github.com/NixOS/nixpkgs/pull/519568) that still hasn't made it to master. Calculating percentages manually:
```
x86_64-linux: 2586879747955 -> 2537418487448. percent change: -1.91%
aarch64-linux: 2303158118683 -> 2305054657508. percent change: +0.08%
aarch64-darwin: 2004247677067 -> 2005544586885. percent change: +0.06%
```
The slight diff in the other systems is from run-to-run variance, as minimal-bootstrap is only used on x86. I believe -1.9% to be a fairly accurate metric for that PR. I'm sure there are cases where instructions don't tell the whole story, but I think it's a fairly good one.

## What this PR does _not_ do (yet)

 `eval.compare` (the function that produces the Eval Summary page) isn't aware of the instructions metric yet. This requires some design work, as my ideal implementation would:
- Stop printing `cpu.time` and nondeterministic GC attributes
- Stop including p / t values, as the remaining metrics should all be deterministic
- Print the instructions data with a calculated percentage (potentially per-system, as a single system can have a large regression, and averaging may mask this)

These are all things that could be easily bikeshed, and it requires some time on my end to dive into the Python script. I want to land this in a future PR, so this PR can focus on purely the technical end.

Because the comparison logic hasn't been updated, `countInstructions` is still set to false in GHA. Enabling it would mean nothing if we're not printing it for the user.

In the faraway future, I'd love to automatically print a message if the number of instructions meaningfully regresses. But that's just a pipe dream at this time.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/538429
base-commit: fa5b5acb16c644e40d77e4db655c3d16fa255486
