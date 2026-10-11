From: "m9tdev" <m9tdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ipsw: 3.1.673 -> 3.1.736
Date: Sun, 11 Oct 2026 23:23:08 +0000
Message-ID: <573010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573010
X-GitHub-Login: m9tdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/blacktop/ipsw/releases/tag/v3.1.736

## Things done

- **Update to 3.1.736.** With 3.1.673, `ipsw download dev` (Apple Developer Portal) fails at sign-in: `failed to deserialize response body JSON: invalid character '<'`. 3.1.736 signs in and downloads (tested 2026-10-11 with an Xcode 27 download).
- **`proxyVendor = true`.** In newer releases, `internal/diff/sandbox.go` and `cmd/ipsw/cmd/sb/sb_reach.go` (both `//go:build sandbox`) import `pkg/sandbox`, which upstream keeps out of git (`.gitignore`; closed source). The default build does not compile them, but `go mod vendor` resolves the imports of all build tags and fails with `no required module provides package github.com/blacktop/ipsw/pkg/sandbox`. Upstream's goreleaser config uses `go mod download` for the same reason.
- **Version flags fixed.** `-X …AppVersion==${version}` made `ipsw version` print `=3.1.673`. Now it prints `Version: 3.1.736, BuildCommit: v3.1.736`.

- Built on x86_64-linux (NixOS) against master `cb90777e`.
- Tested: `ipsw version`, `ipsw download dev` (sign-in with 2FA, Xcode download).
- `nixfmt` passes.
- [ ] Not tested on Darwin or aarch64-linux.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/573010
base-commit: 3554b585247dd6c35dd977073d852cee72d1cc28
