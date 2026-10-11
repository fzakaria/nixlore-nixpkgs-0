From: "henrikschristensen" <henrikschristensen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] blobl_lsp: init at 0.7.0
Date: Sun, 11 Oct 2026 15:23:24 +0000
Message-ID: <572854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572854
X-GitHub-Login: henrikschristensen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds [blobl_lsp](https://codeberg.org/hsctech/blobl_lsp), a language server
for [Bloblang](https://warpstreamlabs.github.io/bento/docs/guides/bloblang/about/),
the mapping language used by Bento (packaged in nixpkgs as `bento`; neither
`bento` nor `benthos` ships an LSP binary, so this fills the gap).

The package fetches the `v0.7.0` tag from Codeberg with `fetchFromCodeberg`,
builds with `buildGo127Module` (upstream's `go.mod` requires Go >= 1.27.1,
newer than the current default `go`), runs upstream's test suite in
`checkPhase`, and ships `passthru.updateScript = nix-update-script { }` for
automatic bumps.

Maintainer entry for myself (`henrikschristensen`) is in the first commit, per
convention.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
  — `blobl_lsp` answers an LSP `initialize` handshake over stdio and reports
  `serverInfo.version == "0.7.0"` (verifies the ldflags version stamping).
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).
- [x] `nixpkgs-vet` passes; `nixpkgs-review wip` passes (1 package built:
  blobl_lsp).

## AI/automation disclosure

This contribution was prepared with AI-assistant tooling (code generation for
the package expression, research summaries of nixpkgs conventions). Every
artifact was reviewed, built, and tested by me locally before submission, and
I take full responsibility for it, per the nixpkgs automation policy.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/572854
base-commit: 2f2f08d2dcd580b55760becbf0d483d8bcaa25d3
