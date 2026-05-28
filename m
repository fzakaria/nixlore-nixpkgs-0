From: "humemm" <75555696+humemm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] restate: use cargoLock instead of cargoHash
Date: Thu, 28 May 2026 17:28:10 +0000
Message-ID: <525262.patch.890aaf5ce0dd@nixpkgs.nixlore.dev>
In-Reply-To: <525262@nixpkgs.nixlore.dev>
References: <525262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525262/commits/890aaf5ce0dd66c4b6abf8cb5247db51bc5d2631
X-GitHub-Login: humemm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cargoHash produces non-deterministic hashes due to nix-prefetch-git
fetching git dependencies with submodules. Switch to cargoLock with
explicit outputHashes for reproducible builds.
---
 pkgs/by-name/re/restate/Cargo.lock  | 11524 ++++++++++++++++++++++++++
 pkgs/by-name/re/restate/package.nix |    16 +-
 2 files changed, 11539 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/re/restate/Cargo.lock

[nixlore: this patch is 276979 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/by-name/re/restate/Cargo.lock b/pkgs/by-name/re/restate/Cargo.lock
diff --git a/pkgs/by-name/re/restate/package.nix b/pkgs/by-name/re/restate/package.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/890aaf5ce0dd66c4b6abf8cb5247db51bc5d2631.patch
