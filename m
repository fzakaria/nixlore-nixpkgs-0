From: "snapetech" <snapetech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] pleazyng-bin: update to 3.0.45
Date: Mon, 09 Nov 2026 22:56:02 +0000
Message-ID: <585758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585758
X-GitHub-Login: snapetech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update `pleazyng-bin` to the published Pleazyng v3.0.45 release, without replacing `plezy`.

The package uses the authenticated x64 and ARM64 release-bundle SHA-256 values and WebKit runtime metadata from v3.0.45. GPL packaging helpers remain fetched by checksum from the immutable Pleazyng release commit, preserving their original licensing. The FHS environment preserves the released native media components. Image-loader caches are generated on the native architecture. The WebKit bubblewrap adapter exposes only the immutable runtime closure read-only and retains WebKit's namespace and seccomp arguments.

Validation: the equivalent generated Nix release recipe built successfully on native x86_64 Linux and aarch64 Linux using pinned nixpkgs revision `4fe25e12eb9f4c744966dd3de5a05246cf098601` ([qualification run](https://github.com/snapetech-org/pleazyng/actions/runs/44904370481)). That run validates both release bundles, source hashes, and native builds of the generated recipe; the Nixpkgs `package.nix` expression itself has not been independently rebuilt from this PR checkout. `nixpkgs-review` has not been run. Hardware video playback, HDR/neural providers, and a full NixOS desktop session are not qualified by these builds.

Automation disclosure: OpenAI Codex (GPT-6) prepared the code, this summary, and native qualification tooling. Commit messages contain `Assisted-by` trailers. The repository owner reviewed the contribution before submission.

## Things done

- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux (equivalent generated recipe)
  - [x] aarch64-linux (equivalent generated recipe)
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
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
[NixOS tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/585758
base-commit: f3d8b70df913d69c7c570621ec68d8c01778e76c
