From: "conao3" <conao3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pierrejo: init at 0-unstable-2026-05-25
Date: Tue, 26 May 2026 09:34:53 +0000
Message-ID: <524378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524378
X-GitHub-Login: conao3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


## Description of changes

Adds `pierrejo`, the Pierre diffs integration layer for Forgejo.

The package builds the frontend assets as `pierrejo` and exposes the SSR sidecar, Forgejo assets, templates, Forgejo patches, and a `mkForgejoWithPierre` helper through passthru attributes. The package is marked unfree because the upstream repository does not provide a license file.

This also adds `conao3` to `maintainer-list.nix` for the new package.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file#conf-sandbox))
  - [ ] `sandbox = true` is set in `nix.conf`
  - [x] not applicable
- [x] Tested, as applicable:
  - [x] `NIXPKGS_ALLOW_UNFREE=1 nix-build -A pierrejo --no-out-link --impure`
  - [x] `NIXPKGS_ALLOW_UNFREE=1 nix-build -A pierrejo.ssrPackage --no-out-link --impure`
  - [x] `NIXPKGS_ALLOW_UNFREE=1 nix-build -A pierrejo.assets --no-out-link --impure`
  - [x] `PIERRE_SSR_SOCKET=/tmp/pierrejo-test.sock PIERRE_SSR_CACHE_DIR=/tmp/pierrejo-cache $(nix-build -A pierrejo.ssrPackage --no-out-link --impure)/bin/pierre-ssr`
  - [x] `curl --unix-socket /tmp/pierrejo-test.sock -fsS -X POST http://localhost/tokenize -H 'content-type: application/json' --data '{"code":"let x = 1;","language":"javascript","theme":"dark"}'`
- [ ] Tested compilation of all packages that depend on this change using `nixpkgs-review`
- [x] Tested basic functionality of all binary files
- [x] The contribution fits within Nixpkgs contribution standards
- [x] The commit message follows the commit conventions

---
Assisted-by: Yui:gpt-5.5

---
GitHub: https://github.com/NixOS/nixpkgs/pull/524378
base-commit: 87fcb8ea8bba4b3211a4f9f341d7259c13506a2a
