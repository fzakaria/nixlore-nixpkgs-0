From: "larry0x" <larry0x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cc-safety-net: init at 2.4.1
Date: Wed, 16 Sep 2026 21:42:25 +0000
Message-ID: <564034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564034
X-GitHub-Login: larry0x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds [cc-safety-net](https://github.com/kenryu42/cc-safety-net), a hook for coding agent CLIs (Claude Code and others) that blocks destructive commands and secret file access before a tool call runs. Homepage: <https://ccsafetynet.com>.

Packaging notes:

- Built from the tagged source with bun, following the handrolled pattern of existing bun packages (opencode, gitlab-ci-local): a fixed-output `node_modules` derivation, then the upstream build script.
- The build script is invoked directly instead of through `bun run build`, because upstream's wrapper (`scripts/project-bun.ts`) downloads its pinned bun release from the network when the running bun's version differs.
- `bun install --cpu="*" --os="*"` makes the `node_modules` output platform-independent, so a single `outputHash` serves all systems.
- The upstream repository commits `dist/`; the build removes it first, so the install ships what the build produced. The rebuilt `dist/` is byte-for-byte identical to the npm 2.4.1 tarball.
- Runtime is plain nodejs; the two bin names (`cc-safety-net`, `ccsn`) match the npm package.

AI disclosure, per the automation/AI policy: the package expression and this PR description were drafted with Claude Code (model: Claude Fable 5, claude-fable-5), then reviewed, built, and tested by the author, who runs the package daily.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/564034
base-commit: 23abd97a6a3e5e442fb97571e8a3eae63c9c87e6
