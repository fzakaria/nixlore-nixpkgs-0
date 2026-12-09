From: "silicalet" <silicalet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] [Backport release-26.11] atomgit-cli: 0.7.4 -> 0.7.5
Date: Wed, 09 Dec 2026 08:35:44 +0000
Message-ID: <599740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599740
X-GitHub-Login: silicalet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport of #598167 and #599062 to `release-26.11`.

## Commits

- `a6e61a93d` — atomgit-cli: 0.7.4 -> 0.7.5 (#598167)
- `196bb8282` — atomgit-cli: allow loopback networking for Darwin tests (#599062)

Both commits are on `master`. The Darwin fix has to come along with the version
bump: 0.7.5's tests bind a loopback port and fail in the Darwin sandbox
(`panic: httptest: failed to listen on a port: listen tcp6 [::1]:0: bind: operation not permitted`).

Minor version update without breaking changes; `vendorHash` is unchanged, so only
`atomgit-cli` itself is rebuilt.

## Tested

- [x] `nixfmt --check`
- [x] `nix-instantiate --eval -E '(import ./. {}).atomgit-cli.version'` → `"0.7.5"` on `release-26.11`
- [x] resulting `pkgs/by-name/at/atomgit-cli/package.nix` is byte-identical to `master`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/599740
base-commit: d6c656e748b5802e24db308d95cd101b4c13f307
