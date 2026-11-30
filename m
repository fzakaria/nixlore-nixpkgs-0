From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustup: reach Nix store paths through per-toolchain symlinks
Date: Mon, 30 Nov 2026 09:27:09 +0000
Message-ID: <593462.r6109629221@nixpkgs.nixlore.dev>
In-Reply-To: <593462@nixpkgs.nixlore.dev>
References: <593462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593462#pullrequestreview-6109629221
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested on x86_64-linux and aarch64-linux runners against the parent commit.  After installing stable, switching to a rebuilt rustup and deleting the old one from the store, master can't link hello ("ld-wrapper.sh: No such file or directory") but this PR can, and the rustup tests pass on both.  Dangling links get fixed by the next proxied call.

With a read-only toolchain dir (shared RUSTUP_HOME) and links pointing at another rustup's paths that still exist, every proxied command fails with "failed to update .../nix-support/ld.so: Permission denied", even though the toolchain would run.  Could nix_update_links warn and carry on there?  Also, moving RUSTUP_HOME now breaks rustc itself, where master only broke ld.lld (#514695), so a move needs a reinstall.  Maybe worth a line in the description.

This fixes #281604 too.

[Run logs](https://github.com/yzhou216/runner-sandbox/actions/runs/46385805399)
