From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Revert ".devcontainer: nixfmt-rfc-style -> nixfmt"
Date: Tue, 05 Aug 2025 20:36:10 +0000
Message-ID: <431258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431258
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#430330

As per https://github.com/NixOS/nixpkgs/issues/425583 and https://github.com/NixOS/nixpkgs/pull/430330#issuecomment-3156334137, I believe this was bumped prematurely.

Unless the devcontainer is using the in-tree copy of nixpkgs, the CI-pinned revision, or some other known-to-be up-to-date revision... If we can guarantee the devcontainer always uses an up-to-date nixpkgs, then this can be closed.

If the devcontainer is using nixpkgs from (e.g.) the NIX_PATH, then we don't know whether `pkgs.nixfmt` is the rfc-style formatter or the classic version. That's because NIX_PATH may contain an old revision or a stable release.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/431258
base-commit: 8c450a7f5f9b5cb9cbbf7855c2ba8d58968f621a
