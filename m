From: "ooonea" <ooonea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/nvidia: use nvidia-modprobe to create device nodes
Date: Thu, 15 Oct 2026 20:20:51 +0000
Message-ID: <574587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574587
X-GitHub-Login: ooonea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The unconditional `mknod` commands fail when the driver has already created its nodes, and leave stale UVM major numbers after module reloads (#285148). Use NVIDIA’s native helper to handle existing nodes and the driver’s device-file parameters. Preserve GPU minor enumeration, create the reverse-link directory first, and run only for module add events.

Backport the companion concurrent-creation fix prepared for NVIDIA/nvidia-modprobe: [450f0c15](https://github.com/ooonea/nvidia-modprobe/commit/450f0c15ad9229fe5f4d3f80ae4d95e42d9c038e). It accepts `EEXIST` only for the requested character device and preserves genuine creation and permission failures.

Validation: official formatter unchanged; packaged 595.71.05 built with the identical patch bytes and hash through a local fetchpatch URL; 24 actual-source cases pass for both 595.71.05 and 615.71.09 (two concurrent cases fail before the change). The real packaged helper and extracted rule commands pass isolated filesystem scenarios covering GPU minors 0/3, existing nodes, custom ownership/mode, changed UVM majors, `EPERM` and remove events. Proprietary, open and datacenter module evaluations and all three generated-rule syntax checks pass. Standard initrd rules are separate; no hardware boot or module reload was performed. The final remote patch fetch must pass before this PR is opened.

Prepared with assistance from OpenAI Codex (gpt-6.1-sol).

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/574587
base-commit: fe13242281a67641c0102cdb1087f0ebe586c7df
