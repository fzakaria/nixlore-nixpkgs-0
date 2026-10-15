From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] codex: strip codex-voice-host
Date: Thu, 15 Oct 2026 16:49:04 +0000
Message-ID: <574525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574525
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #574464, originally caused by openai/codex#41902 and #566925.

Expand to see the result from running dix <https://github.com/manic-systems/dix> on this PR for `x86_64-linux`.
```
$ dix $(nix build --no-link --print-out-paths github:NixOS/nixpkgs/77d2ee0ea0d210eee42b458819e9cea9ec1ff6f1#codex github:NixOS/nixpkgs/4e80bbca47f2fd4a3ed320f55b690fb32ebca634#codex)
<<< /nix/store/sr1ag395cd0hbr7a2jrrza7vr4yzdv74-codex-0.162.1
>>> /nix/store/j6ap3mxk4and151iy3v6zrzvvdvg2rry-codex-0.162.1

CHANGED
[C.] codex         -55.8 MiB
[D.] gcc           16.2.0, <unchanged> -> <unchanged>, -280 MiB
[D.] glibc         2.44-25-bin, 2.44-25-dev, <unchanged> -> <unchanged>, -5.30 MiB

REMOVED
[R.] gmp           6.3.0, -727 KiB
[R.] isl           0.20, -2.61 MiB
[R.] libmpc        1.4.1, -302 KiB
[R.] linux-headers 7.2, -7.20 MiB
[R.] mpfr          4.2.2, -812 KiB

PATHS: 151 -> 143 (+1, -9)
SIZE: 1.31 GiB -> 990 MiB
DIFF: -353 MiB
```
The command above was written by Claude.

Expand to see the result from running dix <https://github.com/manic-systems/dix> on this PR for `aarch64-linux`.
```
$ dix $(nix build --no-link --print-out-paths github:NixOS/nixpkgs/77d2ee0ea0d210eee42b458819e9cea9ec1ff6f1#codex github:NixOS/nixpkgs/4e80bbca47f2fd4a3ed320f55b690fb32ebca634#codex)
<<< /nix/store/vqzkbr7bxlwpdgpn70gwlmh0pbvl3iwa-codex-0.162.1
>>> /nix/store/shlqcf2g64s4l875g174prlpifggv7yf-codex-0.162.1

CHANGED
[C.] codex         -56.4 MiB
[D.] gcc           16.2.0, <unchanged> -> <unchanged>, -267 MiB
[D.] glibc         2.44-25-bin, 2.44-25-dev, <unchanged> -> <unchanged>, -5.41 MiB

REMOVED
[R.] gmp           6.3.0, -575 KiB
[R.] isl           0.20, -2.56 MiB
[R.] libmpc        1.4.1, -355 KiB
[R.] linux-headers 7.2, -7.08 MiB
[R.] mpfr          4.2.2, -733 KiB

PATHS: 151 -> 143 (+1, -9)
SIZE: 1.33 GiB -> 1.00 GiB
DIFF: -340 MiB
```
The command above was written by Claude.

Expand to see the result from running dix <https://github.com/manic-systems/dix> on this PR for `aarch64-darwin`.
```
$ dix $(nix build --no-link --print-out-paths github:NixOS/nixpkgs/77d2ee0ea0d210eee42b458819e9cea9ec1ff6f1#codex github:NixOS/nixpkgs/4e80bbca47f2fd4a3ed320f55b690fb32ebca634#codex)
<<< /nix/store/6si7sxli8b3xailcwlvz52bym5g1vpld-codex-0.162.1
>>> /nix/store/136dqpl7jpp8kqxc46b2vrjh811wfcbf-codex-0.162.1

CHANGED
[C.] codex -741 KiB

PATHS: 119 -> 119 (+1, -1)
SIZE: 1.97 GiB -> 1.97 GiB
DIFF: -741 KiB
```
The command above was written by Claude.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/574525
base-commit: d1c92bb2246856948aab01e376e3a928b4a53bcb
