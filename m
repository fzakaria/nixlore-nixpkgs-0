From: "Clay Molitor" <ClayMolitor@Live.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fish: fix cross-compilation
Date: Fri, 11 Sep 2026 06:39:54 +0000
Message-ID: <562169.patch.e168b6feaee3@nixpkgs.nixlore.dev>
In-Reply-To: <562169@nixpkgs.nixlore.dev>
References: <562169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562169/commits/e168b6feaee3792da224a3774d214bccc691eee8
X-GitHub-Login: molitorclay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fish 4.x's cargo workspace includes `xtask`, a build-platform helper
whose transitive dep graph reaches pcre2-sys. Under cross, cargo
links it against the target's libpcre2 (from NIX_LDFLAGS) with the
build-platform ld, which rejects the incompatible .so.

Add build-platform pcre2 to depsBuildBuild and set the matching
CARGO_TARGET_<build>_RUSTFLAGS. Guarded on cross; native unchanged.

Fixes #546020

Assisted-by: Claude Code (Anthropic Claude Opus 4.7)
---
[nixlore: this commit changes 54365 files, too many to show as a patch.]

The whole patch: https://github.com/NixOS/nixpkgs/commit/e168b6feaee3792da224a3774d214bccc691eee8.patch
