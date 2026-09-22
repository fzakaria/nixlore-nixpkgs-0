From: "szkiba" <szkiba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] xk6: fix version reporting, runtime go dependency, and metadata
Date: Tue, 22 Sep 2026 13:16:22 +0000
Message-ID: <565840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565840
X-GitHub-Login: szkiba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

xk6's `version` command always reported the hardcoded fallback
`0.0.0-devel`, xk6 depends on the `go` toolchain at runtime but never
declared it, and `meta.homepage`/`meta.description` didn't describe
xk6 itself. This PR fixes all three, each as its own commit.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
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

## Details

**Version reporting** — Nix's `fetchFromGitHub` doesn't preserve `.git`, so
xk6's runtime VCS-stamp lookup (`debug.ReadBuildInfo()`) never finds a
version and falls back to the literal `"0.0.0-devel"`. Set it via
`-ldflags -X`, the same mechanism xk6's own `.goreleaser.yaml` uses.

**Runtime `go` dependency** — `xk6 build`/`run`/`new` shell out to the `go`
toolchain to compile custom k6 binaries. Added `go` as a `buildInput` and
wrapped the binary (`wrapProgram`) so `go` is on `PATH` automatically,
instead of silently failing or requiring a separate manual install.

**Metadata** — `homepage` pointed at k6.io, the k6 project's own site, not
xk6's; changed to xk6's GitHub repo. `description` was a paraphrase;
replaced with xk6's actual GitHub repo description.

## AI disclosure

Per the [automation/AI policy], I used Claude Code (Claude Sonnet 5) to
investigate xk6's version-reporting and runtime-dependency behavior and
to draft these changes; I reviewed and tested each change myself before
submitting. Each commit carries an `Assisted-by:` trailer accordingly.

[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage
[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/565840
base-commit: b8ba068c7ff3db7b45952eca7a36294983e34c4b
