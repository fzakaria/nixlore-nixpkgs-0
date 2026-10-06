From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] llama-cpp-{cuda,rocm,vulkan}: fix auto-update opt-out
Date: Tue, 06 Oct 2026 00:09:42 +0000
Message-ID: <570677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570677
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Anchor meta.position in each flavor wrapper so nixpkgs-update sees
its opt-out comment instead of inspecting the shared llama-cpp
derivation. Follow the gpclient fix in 60f62af6ed62 and 344a3c2437fe.
```shell
> EDITOR=echo nix edit -f . llama-cpp
/Users/ihrachyshka/src/nixpkgs/pkgs/by-name/ll/llama-cpp/package.nix

> EDITOR=echo nix edit -f . llama-cpp-vulkan
/Users/ihrachyshka/src/nixpkgs/pkgs/by-name/ll/llama-cpp-vulkan/package.nix

> EDITOR=echo nix edit -f . llama-cpp-cuda
/Users/ihrachyshka/src/nixpkgs/pkgs/by-name/ll/llama-cpp-cuda/package.nix

> EDITOR=echo nix edit -f . llama-cpp-rocm
/Users/ihrachyshka/src/nixpkgs/pkgs/by-name/ll/llama-cpp-rocm/package.nix
```
## Things done

- Built on platform:
  - [ ] x86_64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/570677
base-commit: 0853f890f098f820732adc29ea7bcab60eeb80a9
