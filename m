From: "jemand771" <jemand771@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] blender: respect cudaCapabilities
Date: Sat, 27 Jun 2026 01:04:38 +0000
Message-ID: <535873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535873
X-GitHub-Login: jemand771
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this should speed up builds by not building binaries for unused cuda compute levels

see https://developer.nvidia.com/cuda/gpus
and https://github.com/blender/blender/blob/1f262d6832021d855a643c5c6afbb0ee60194356/CMakeLists.txt#L650-L653

this change won't show up in hydra/nixpkgs-review/... builds because nixpkgs needs something like
```nix
{ pkgs, ... }:
{
  nixpkgs.config = {
    cudaSupport = true;
    cudaCapabilities = [ "8.9" ];
    cudaForwardCompat = true;
    allowUnfreePredicate = pkgs._cuda.lib.allowUnfreeCudaPredicate;
  };
}
```
to kick in. so don't necessarily trust green checkmarks everywhere for this (but trust :sparkles:  _me_ :sparkles:, I tried it)

~~I haven't actually benchmarked build times to see if this _helps_ (38°C outside + cpu at full tilt for 20min = yikes), but imo setting the option is "correct" either way.~~
on my machine (7950x3d)  this yields ~14:45 -> ~12:30, so a 15% speedup (not sure how scientific that is)

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/535873
base-commit: c510ce00a47128a155f9615d8ba6e53bbafb1dbd
