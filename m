From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] chatgpt: package primary runtime
Date: Sat, 31 Oct 2026 08:20:40 +0000
Message-ID: <581299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581299
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- **chatgpt: use nix-built primary runtime**
- **chatgpt: trim libraries from primary runtime**

ChatGPT downloads its `codex-primary-runtime` (Node, Python, LibreOffice, Git, …) into `~/.cache/codex-runtimes`. Its prebuilt binaries are not patched for NixOS, so workspace dependencies do not work. See https://github.com/NixOS/nixpkgs/pull/577591#pullrequestreview-5623952603

- Package the runtime as `chatgpt.primaryRuntime`. It is autopatchelfed; bundled Git (needs Debian's libcurl-gnutls ABI) is replaced with `gitMinimal`, and bundled libraries that nixpkgs provides with a compatible ABI are removed.
- Patch the app bundle to resolve the runtime from the store, refuse in-app installs and updates, and sync the runtime's bundled plugins at startup from a writable copy. Each replacement requires an exact occurrence count across `app/.vite/build/*.js`, and the patched files are checked with `node --check`, so an upstream change fails the build instead of silently re-enabling the download. (We may have to keep an eye on it EVERY TIME the package is updated)
- `update.sh` now also tracks the runtime version, resolved the same way the app does it (Statsig runtime config, falling back to `LATEST.json`).

One thing I'm still a bit hesitant about, though, is that this balloons our entire closure to 4.4 GiB, which is kind of crazy... But after digging into it, I don't think there's much we can do to shrink it.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/581299
base-commit: 6959d82b502ff5523f0e7d9d6e2e875f7e4cd48f
