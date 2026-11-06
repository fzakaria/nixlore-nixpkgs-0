From: "dwoffinden" <dwoffinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] proton-drive-cli: relax bun version check
Date: Fri, 06 Nov 2026 21:40:37 +0000
Message-ID: <584165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584165
X-GitHub-Login: dwoffinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently fails with:
```
building /nix/store/qd7lcin8i05bhj6a2pzchxl8qfmqqij2-proton-drive-cli-0.9.0.drv...
structuredAttrs is enabled
Using versionCheckHook
Running phase: unpackPhase
unpacking source archive /nix/store/ikdr2cvcx0a7zdrfxlaf9ks70lhgm0fc-source
source root is source/cli
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
Running phase: buildPhase
$ bun ./scripts/build-cli.mjs
Bun 1.4.2 is required, but 1.4.4 is running (/nix/store/7py3q3rn0qbcyzwqk6mdbyd8r1m9x54r-bun-1.4.4/bin/bun).
Install Bun 1.4.2 (https://bun.com/docs/installation) and retry.
error: script "build" exited with code 1
error: Cannot build /nix/store/qd7lcin8i05bhj6a2pzchxl8qfmqqij2-proton-drive-cli-0.9.0.drv.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/km0ff0j5fbc6bzsl9fp8jkwi08ik4xjf-proton-drive-cli-0.9.0
       Last 13 log lines:
       > structuredAttrs is enabled
       > Using versionCheckHook
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/ikdr2cvcx0a7zdrfxlaf9ks70lhgm0fc-source
       > source root is source/cli
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > Running phase: buildPhase
       > $ bun ./scripts/build-cli.mjs
       > Bun 1.4.2 is required, but 1.4.4 is running (/nix/store/7py3q3rn0qbcyzwqk6mdbyd8r1m9x54r-bun-1.4.4/bin/bun).
       > Install Bun 1.4.2 (https://bun.com/docs/installation) and retry.
       > error: script "build" exited with code 1
       For full logs, run:
         nix log /nix/store/qd7lcin8i05bhj6a2pzchxl8qfmqqij2-proton-drive-cli-0.9.0.drv
```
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
GitHub: https://github.com/NixOS/nixpkgs/pull/584165
base-commit: a414bf1c2dab1a02ea63945a234ae5bdfda0ac98
