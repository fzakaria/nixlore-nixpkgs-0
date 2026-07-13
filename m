From: "jcam3ron" <jcam3ron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gitlab-duo: 8.89.0 -> 9.3.0
Date: Mon, 13 Jul 2026 04:13:42 +0000
Message-ID: <541308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541308
X-GitHub-Login: jcam3ron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream gitlab-lsp migrated from npm to bun (bun.lock) in v8.90.0, so the previous buildNpmPackage approach no longer applies. This reworks the derivation to:

- Use stdenvNoCC.mkDerivation with a fixed-output node_modules derivation that runs bun install --frozen-lockfile.
- Remove the now-obsolete update.sh and missing-hashes.patch; updates now go through nix-update-script with --subpackage node_modules.
- Bundle the CLI straight from TypeScript source via the _ts-source export condition. Upstream's release build relies on a turbo remote cache to supply each workspace dependency's prebuilt dist/; that isn't available offline, so --conditions _ts-source is passed to resolve TypeScript sources directly instead.
- Use bun build --compile --target=bun rather than the upstream compile_executables.ts script. The upstream script downloads a platform-specific bun runtime from npm at build time (e.g. bun-linux-x64-baseline), which is blocked by the Nix sandbox on Linux. --target=bun uses the running bun binary itself as the standalone-executable template, avoiding any network access. The required --define constants and compile flags are passed directly.

This change was prepared with the assistance of Claude Code; I have reviewed it and take responsibility for its correctness.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/541308
base-commit: 2b2e8bc14aa01c47687d5b36f624f29bc9635aa5
