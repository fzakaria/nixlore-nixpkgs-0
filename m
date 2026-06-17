From: "ELHart05" <ELHart05@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] syncpack: init at 15.3.2
Date: Wed, 17 Jun 2026 00:31:34 +0000
Message-ID: <532508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532508
X-GitHub-Login: ELHart05
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds syncpack, a CLI that keeps dependency versions consistent across large
JavaScript monorepos (https://syncpack.dev). Upstream is written in Rust, so
this packages it with rustPlatform.buildRustPackage. I'm adding myself as the
maintainer.

One test, issue_334_nested_gitignore_excludes_build_directory, is skipped: it
expects a nested .gitignore to take effect, which the `ignore` crate only
honours inside a real git repository. The sandbox builds from a source tarball
with no .git, so that rule never applies. The rest of the suite runs.

###### Things done

- Built on x86_64-linux.
- Ran the binary: `syncpack --version` prints `syncpack 15.3.2` (wired up via
  versionCheckHook, so it runs in the sandbox too).
- Formatted with nixfmt-rfc-style.
- Added myself to maintainers/maintainer-list.nix in its own commit.
- Package has meta.description, meta.homepage, meta.license (MIT),
  meta.mainProgram, and a maintainer.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/532508
base-commit: 8cf9f7fff1426b388a6421ca0b7bd5eb231d9d8c
