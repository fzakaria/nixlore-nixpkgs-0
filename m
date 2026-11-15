From: "81reap" <81reap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.gpurir: rename from gpu-rir
Date: Sun, 15 Nov 2026 20:10:40 +0000
Message-ID: <588725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588725
X-GitHub-Login: 81reap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream project is named gpuRIR, but `pythonMetadataCheckPhase` looked for the old pname `gpu-rir` and failed the build.

Assisted-By: Claude Opus 5.5

Issue discovered while working on #587421

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
```bash
$ NIXPKGS_ALLOW_UNFREE=1 nix-build --no-out-link -A python313Packages.gpurir -A python314Packages.gpurir
/nix/store/j1hyg11ypnv5iy5s3l9zay6hfcwrjjky-python3.13-gpurir-0-unstable-2025-01-20
/nix/store/ra2c44wmwab38rwhxbk4lixr5njycpg6-python3.14-gpurir-0-unstable-2025-01-20

$ NIXPKGS_ALLOW_UNFREE=1 nix-instantiate --eval --strict -E 'with import ./. { }; map (p: p.name) [ python313Packages.gpu-rir python314Packages.gpu-rir ]'
[ "python3.13-gpurir-0-unstable-2025-01-20" "python3.14-gpurir-0-unstable-2025-01-20" ]
```
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
```bash
$ cat gpurir-smoke.py
import numpy as np
import gpuRIR

speed_of_sound = 343.0
sample_rate = 16000.0
room_size = [3, 3, 2.5]
source = np.array([[1, 2, 0.5]])
receiver = np.array([[1, 1, 0.5]])

reflection_coefficients = gpuRIR.beta_SabineEstimation(room_size, 0.5)
image_sources = gpuRIR.t2n(0.1, room_size)
impulse_response = gpuRIR.simulateRIR(room_size, reflection_coefficients, source, receiver, image_sources, 0.1, sample_rate)[0, 0]

distance = np.linalg.norm(source - receiver)
expected_ms = 1000 * distance / speed_of_sound
measured_ms = 1000 * np.argmax(np.abs(impulse_response)) / sample_rate
print(f"gpuRIR {len(impulse_response)} samples, direct sound expected at {expected_ms:.2f} ms, peak at {measured_ms:.2f} ms")

$ NIXPKGS_ALLOW_UNFREE=1 nix-shell -I nixpkgs=. -p "python313.withPackages (ps: [ ps.gpurir ])" "python314.withPackages (ps: [ ps.gpurir ])" --run "python3.13 gpurir-smoke.py && python3.14 gpurir-smoke.py"
gpuRIR 1600 samples, direct sound expected at 2.92 ms, peak at 2.94 ms
gpuRIR 1600 samples, direct sound expected at 2.92 ms, peak at 2.94 ms
```
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
```bash
$ nix run nixpkgs#nixpkgs-review -- pr 588725 --no-shell --print-result

================================================================================
PR #588725: python3Packages.gpurir: rename from gpu-rir
================================================================================
Author: 81reap
Branch: 81reap:python3Packages-gpurir-rename -> NixOS:master
State: open
Status: Draft

[...]

--------- Report for 'x86_64-linux' ---------
2 packages present in ofBorgs evaluation, but not found in the checkout:
python313Packages.gpu-rir python314Packages.gpu-rir

2 packages built:
python313Packages.gpurir python314Packages.gpurir

Logs can be found under:
/home/reap/.cache/nixpkgs-review/pr-588725-1/logs

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 588725`
Commit: `9a558c82151328920728fc1bd9d1b371d9e19370`

---
### `x86_64-linux`
<details>
  <summary>⏩ 2 packages present in ofBorg's evaluation, but not found in the checkout:</summary>
  <ul>
    <li>python313Packages.gpu-rir</li>
    <li>python314Packages.gpu-rir</li>
  </ul>
</details>
<details>
  <summary>✅ 2 packages built:</summary>
  <ul>
    <li>python313Packages.gpurir</li>
    <li>python314Packages.gpurir</li>
  </ul>
</details>


$ git worktree remove -f /home/reap/.cache/nixpkgs-review/pr-588725-1/nixpkgs
```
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
GitHub: https://github.com/NixOS/nixpkgs/pull/588725
base-commit: d4a0d6baf1115a52a76ea263d1a5796487ff2f1f
