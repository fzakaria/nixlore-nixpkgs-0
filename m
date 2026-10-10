From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/10] python3Packages.vllm: fix CUDA build
Date: Sat, 10 Oct 2026 18:38:15 +0000
Message-ID: <572573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572573
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Depends on the following PRs (that may be cherry-picked onto this branch until they are merged):

- https://github.com/NixOS/nixpkgs/pull/526691
- https://github.com/NixOS/nixpkgs/pull/571847
- https://github.com/NixOS/nixpkgs/pull/572239
- ~~https://github.com/NixOS/nixpkgs/pull/551189 is closed but was used as a reference for flashinfer-jit-cache~~
- https://github.com/NixOS/nixpkgs/pull/574632

Leaving as draft until those are merged, and some of this PR could also perhaps be split further. But otherwise this is working, so review is welcome now. Suggest reviewing commit-by-commit for the best context.

For unclear to me reasons, vLLM crashes on start if using driver R595 (but works on R615) with `cudaErrorUnsupportedPtxVersion`; I thought that building `pkgsCuda.cudaPackages_13_2.pkgs.python3Packages.vllm` would remedy this, but it did not.

LLM agent was used to assist much of this work but all its work was reviewed and refined by a human (me). I won’t pretend to be a CUDA expert, though.

## Things done

For building and testing, I used this variant:
```
cat <<'EOF' > config.nix
allowUnfree = true;
cudaSupport = true;
cudaCapabilities = [ "12.0" ];
EOF

NIXPKGS_CONFIG="$(pwd)/config.nix" nix-build -A pkgsCuda.python3Packages.vllm
```
I then tested running this with a Blackwell-gen GPU using Qwen3.8-27B-NVFP4 on `kernelPackages.nvidiaPackages.new_feature` (615 driver branch) and performing inference. I didn’t experience any apparent problems in my testing.

I have not yet tested other CUDA versions or capabilities in the interest of build time, and would prefer to wait for some initial feedback before investing in that.

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/572573
base-commit: c40f3fa4eb374e1d5ee89ffe8a72ba531397d257
