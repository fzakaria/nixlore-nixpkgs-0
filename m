From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/16] pkgs/top-level/metrics.nix: tidy, speed up, and document what's happening in this file
Date: Fri, 12 Sep 2025 21:10:56 +0000
Message-ID: <442477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442477
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I took a sick day detour into Nix performance statistics that are tracked on Hydra.

Best reviewed commit by commit.

I validated this was correct by taking a baseline reading before changing anything, then diffing with the end result after all these commits.

Before: 16m41s
After: ~6m37s~ ~5m20s~ 1m59s

That's greater than 8x speedup!

To test it out, run:

```
nix-build pkgs/top-level/release.nix -A metrics
```

- f87776bd7c3cc67de6155ed8c9fd32ebda4bfdb0 Changed to use `stdenvNoCC.mkDerivation` instead of `runCommand`.
- c3f0ef37ebf21bfea5c17a7ef7d53afc39f711bc Added metadata explaining the purpose of `metrics.nix`.
- a34bbb6b9cd5f511fb5d5cff7d2ceb12d927cffb Tidied up variable usage and improved quoting; allowed for unbroken lines.
- 29db1d32be1964eefd223a974f733f261f32ec55 Utilized `__structuredAttrs` in the code.
- b2331161b3aeb84a9a0be008cb1547cb3d34cb56 Removed aggressive variants as they had become identical to non-aggressive variants since Jan 13, 2019.
- 94f1da567e4717c81fc28195a6eb301e720303b6 Configured the `time` command to output JSON and named the JSON files with the `.json` extension.
- b9519e2c0af72fe953c48cfa8e941d558219cfa2 Logged statistics using `jq` with a header included.
- e35ab56228ac9027e54c3eae9267fab48aaccd95 Implemented the `eval-system` parameter for targeting a specific system.
- 146c6b9aadc712723370be6ecee8d28fc8f60331 Switched from XML to JSON for output, ensuring the testing remains the same.
- dfd90bf4c07b6eb3d101190c2ad2369c92ea52d5 Reduced the number of calls to `nix-env -qa` to just once, saving the output for later use with `jq`.
- 251dff3a3e2a057cb7c3f8e46e15e1d95211c012 Added functionality to save raw files and compress the output.
- 4973d53405faece1e5394cc9616fca610641d117 Updated to use the latest Nix version, aligning with CI practices.
- 8ac12754cecbfffadeb97178a32584f9342df04b Disabled aliases during evaluation to prevent numerous warnings, in line with `ci/eval`.
- fda7cefcdbd5e50052dfd3bf9b97ae5cc32d8cf9 Passed `--no-gc-warning` to suppress garbage collection warning messages.
- 32c68bb46e8d51f5833830750af8bbb078299949 Reorganized the script to use the configure, build, and install phases following code review feedback.
- 79feab6cff53917a2fd40be55547faf68ea0eee5 Used the `-print0` option in `find` to handle file names with spaces efficiently.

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

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/442477
base-commit: c01f670ddf4379786a5b4a40bad83bd7acd0b2ba
