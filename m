From: "lmdevv" <lmdevv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] vercel: init at 59.11.7
Date: Tue, 08 Sep 2026 07:18:05 +0000
Message-ID: <561169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561169
X-GitHub-Login: lmdevv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds Vercel CLI 59.11.7 to Nixpkgs.

Vercel CLI is a command-line interface for deploying and managing Vercel projects. See the [Vercel CLI documentation](https://vercel.com/docs/cli) and [release notes](https://vercel.com/docs/cli/release-notes).

Vercel now develops and publishes CLI releases from a private repository, and its public GitHub mirror no longer reliably tracks releases. See the [upstream announcement](https://github.com/vercel/vercel/issues/17408).

The package installs the published Node.js CLI from npm using `buildNpmPackage`. Runtime dependencies are pinned in a committed npm lockfile. `nix-update` discovers npm releases and regenerates the lockfile and dependency hash.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] NixOS tests in [nixos/tests](https://github.com/NixOS/nixpkgs/tree/master/nixos/tests).
  - [ ] Package tests at `passthru.tests`.
  - [ ] Tests in [lib/tests](https://github.com/NixOS/nixpkgs/tree/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/tree/master/pkgs/test).
- [x] Ran [nixpkgs-review](https://github.com/Mic92/nixpkgs-review) on this PR.
- [x] Tested basic functionality of all binary files.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md), and other relevant README files.

### Additional testing

Builds and install checks passed with sandboxing enabled on x86_64-linux and aarch64-darwin.

They include:

- CLI help and version checks for `vercel` and `vc`
- Native addon loading and esbuild TypeScript compilation
- Python-analysis Wasm execution
- Resolution of the pinned builders
- A sandbox-compatible static-site build

npm release discovery, lockfile and hash regeneration, and the already-current case were also verified.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/561169
base-commit: a15afac8691bd24f746255ffbd76306693e4cf7a
